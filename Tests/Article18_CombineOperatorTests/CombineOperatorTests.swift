import XCTest
import Combine
@testable import Article18_CombineOperator

final class CombineOperatorTests: XCTestCase {

    private var cancellables: Set<AnyCancellable> = []

    override func tearDown() {
        cancellables.removeAll()
        super.tearDown()
    }

    func test_movingAverage_threeElementWindow() {
        let subject = PassthroughSubject<Double, Never>()
        var received: [Double] = []

        subject
            .movingAverage(window: 3)
            .sink { received.append($0) }
            .store(in: &cancellables)

        subject.send(1)
        subject.send(2)
        subject.send(3)
        subject.send(4)
        subject.send(5)

        XCTAssertEqual(received, [1, 1.5, 2, 3, 4])
    }

    func test_movingAverage_partialWindow() {
        let subject = PassthroughSubject<Double, Never>()
        var received: [Double] = []

        subject
            .movingAverage(window: 5)
            .sink { received.append($0) }
            .store(in: &cancellables)

        subject.send(10)
        subject.send(20)

        XCTAssertEqual(received, [10, 15])
    }

    func test_movingAverage_passesThroughCompletion() {
        let subject = PassthroughSubject<Double, Never>()
        var completed = false

        subject
            .movingAverage(window: 2)
            .sink(
                receiveCompletion: { _ in completed = true },
                receiveValue: { _ in }
            )
            .store(in: &cancellables)

        subject.send(1)
        subject.send(completion: .finished)
        XCTAssertTrue(completed)
    }

    func test_movingAverage_cancellation() {
        let subject = PassthroughSubject<Double, Never>()
        var received: [Double] = []

        let cancellable = subject
            .movingAverage(window: 2)
            .sink { received.append($0) }

        subject.send(1)
        cancellable.cancel()
        subject.send(2)

        XCTAssertEqual(received, [1])
    }
}
