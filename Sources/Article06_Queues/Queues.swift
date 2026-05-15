import Foundation

// MARK: - Problem 1: Queue using two stacks

public final class StackQueue<T> {
    private var inStack: [T] = []
    private var outStack: [T] = []

    public init() {}

    public func enqueue(_ x: T) {
        inStack.append(x)
    }

    @discardableResult
    public func dequeue() -> T? {
        if outStack.isEmpty {
            while let x = inStack.popLast() {
                outStack.append(x)
            }
        }
        return outStack.popLast()
    }

    public func peek() -> T? {
        if outStack.isEmpty { return inStack.first }
        return outStack.last
    }

    public var isEmpty: Bool { inStack.isEmpty && outStack.isEmpty }
    public var count: Int { inStack.count + outStack.count }
}

// MARK: - Problem 2: Circular queue (ring buffer)

public final class CircularQueue<T> {
    private var storage: [T?]
    private var head = 0
    private var tail = 0
    public private(set) var count = 0
    public let capacity: Int

    public init(capacity: Int) {
        precondition(capacity > 0)
        self.capacity = capacity
        self.storage = Array(repeating: nil, count: capacity)
    }

    public var isEmpty: Bool { count == 0 }
    public var isFull: Bool { count == capacity }

    @discardableResult
    public func enqueue(_ x: T) -> Bool {
        guard !isFull else { return false }
        storage[tail] = x
        tail = (tail + 1) % capacity
        count += 1
        return true
    }

    @discardableResult
    public func dequeue() -> T? {
        guard !isEmpty else { return nil }
        let x = storage[head]
        storage[head] = nil
        head = (head + 1) % capacity
        count -= 1
        return x
    }

    public var front: T? { isEmpty ? nil : storage[head] }
}

// MARK: - Problem 3: Sorted-array priority queue

public struct PriorityQueue<T> {
    private var items: [(value: T, priority: Int)] = []

    public init() {}

    /// Higher `priority` dequeues first; FIFO within the same priority.
    /// O(n) per enqueue.
    public mutating func enqueue(_ value: T, priority: Int) {
        // `>=` keeps equal-priority items in insertion order:
        // a new same-priority item is inserted BEFORE existing peers,
        // so `popLast` returns the earliest-inserted item first.
        let insertIndex = items.firstIndex(where: { $0.priority >= priority })
            ?? items.endIndex
        items.insert((value, priority), at: insertIndex)
    }

    public mutating func dequeue() -> T? {
        items.popLast()?.value
    }

    public var peek: T? { items.last?.value }
    public var isEmpty: Bool { items.isEmpty }
    public var count: Int { items.count }
}
