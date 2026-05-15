import Foundation
import Combine

// MARK: - Publisher

@available(iOS 13.0, macOS 10.15, *)
public struct MovingAveragePublisher<Upstream: Publisher>: Publisher
    where Upstream.Output == Double {

    public typealias Output = Double
    public typealias Failure = Upstream.Failure

    public let upstream: Upstream
    public let window: Int

    public init(upstream: Upstream, window: Int) {
        precondition(window > 0)
        self.upstream = upstream
        self.window = window
    }

    public func receive<S: Subscriber>(subscriber: S)
        where S.Input == Output, S.Failure == Failure {

        let subscription = MovingAverageSubscription(
            window: window,
            subscriber: subscriber
        )
        upstream.subscribe(subscription)
    }
}

// MARK: - Subscription (also a Subscriber upstream)

@available(iOS 13.0, macOS 10.15, *)
final class MovingAverageSubscription<Downstream: Subscriber>: Subscription, Subscriber
    where Downstream.Input == Double {

    typealias Input = Double
    typealias Failure = Downstream.Failure

    private let window: Int
    private let downstream: Downstream
    private var buffer: [Double] = []
    private var runningSum: Double = 0
    private var upstreamSubscription: Subscription?
    private let lock = NSLock()

    init(window: Int, subscriber: Downstream) {
        self.window = window
        self.downstream = subscriber
    }

    // MARK: Subscriber (upstream side)

    func receive(subscription: Subscription) {
        lock.lock()
        upstreamSubscription = subscription
        lock.unlock()
        downstream.receive(subscription: self)
    }

    func receive(_ input: Double) -> Subscribers.Demand {
        lock.lock()
        buffer.append(input)
        runningSum += input
        if buffer.count > window {
            runningSum -= buffer.removeFirst()
        }
        let avg = runningSum / Double(buffer.count)
        lock.unlock()

        return downstream.receive(avg)
    }

    func receive(completion: Subscribers.Completion<Failure>) {
        downstream.receive(completion: completion)
    }

    // MARK: Subscription (downstream side)

    func request(_ demand: Subscribers.Demand) {
        lock.lock()
        let upstream = upstreamSubscription
        lock.unlock()
        upstream?.request(demand)
    }

    func cancel() {
        lock.lock()
        upstreamSubscription?.cancel()
        upstreamSubscription = nil
        lock.unlock()
    }
}

// MARK: - Public extension

@available(iOS 13.0, macOS 10.15, *)
extension Publisher where Output == Double {
    public func movingAverage(window: Int) -> MovingAveragePublisher<Self> {
        MovingAveragePublisher(upstream: self, window: window)
    }
}
