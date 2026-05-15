import Foundation

// MARK: - MinHeap

public struct MinHeap<Element: Comparable> {
    private var storage: [Element] = []

    public init() {}

    public var count: Int { storage.count }
    public var isEmpty: Bool { storage.isEmpty }
    public var min: Element? { storage.first }

    public mutating func insert(_ value: Element) {
        storage.append(value)
        siftUp(from: storage.count - 1)
    }

    @discardableResult
    public mutating func extractMin() -> Element? {
        guard !storage.isEmpty else { return nil }
        storage.swapAt(0, storage.count - 1)
        let minValue = storage.removeLast()
        if !storage.isEmpty { siftDown(from: 0) }
        return minValue
    }

    private mutating func siftUp(from index: Int) {
        var i = index
        while i > 0 {
            let parent = (i - 1) / 2
            guard storage[i] < storage[parent] else { return }
            storage.swapAt(i, parent)
            i = parent
        }
    }

    private mutating func siftDown(from index: Int) {
        var i = index
        let n = storage.count
        while true {
            let left = 2 * i + 1
            let right = 2 * i + 2
            var smallest = i
            if left < n && storage[left] < storage[smallest] { smallest = left }
            if right < n && storage[right] < storage[smallest] { smallest = right }
            if smallest == i { return }
            storage.swapAt(i, smallest)
            i = smallest
        }
    }
}

// MARK: - Problem 1: Kth Largest

public func findKthLargest(_ nums: [Int], _ k: Int) -> Int {
    var heap = MinHeap<Int>()
    for value in nums {
        if heap.count < k {
            heap.insert(value)
        } else if let smallest = heap.min, value > smallest {
            heap.extractMin()
            heap.insert(value)
        }
    }
    return heap.min!
}

// MARK: - Problem 2: Top K Frequent

public func topKFrequent(_ nums: [Int], _ k: Int) -> [Int] {
    var counts: [Int: Int] = [:]
    for value in nums {
        counts[value, default: 0] += 1
    }

    struct Entry: Comparable {
        let frequency: Int
        let value: Int
        static func < (lhs: Entry, rhs: Entry) -> Bool {
            lhs.frequency < rhs.frequency
        }
    }

    var heap = MinHeap<Entry>()
    for (value, frequency) in counts {
        let entry = Entry(frequency: frequency, value: value)
        if heap.count < k {
            heap.insert(entry)
        } else if let smallest = heap.min, entry > smallest {
            heap.extractMin()
            heap.insert(entry)
        }
    }

    var result: [Int] = []
    while let entry = heap.extractMin() {
        result.append(entry.value)
    }
    return result.reversed()
}

// MARK: - Problem 3: Heap-backed priority scheduler

public struct HeapScheduler<Payload> {
    private struct Entry: Comparable {
        let priority: Int
        let sequence: Int
        let payload: Payload

        static func < (lhs: Entry, rhs: Entry) -> Bool {
            if lhs.priority != rhs.priority {
                return lhs.priority > rhs.priority
            }
            return lhs.sequence < rhs.sequence
        }

        static func == (lhs: Entry, rhs: Entry) -> Bool {
            lhs.priority == rhs.priority && lhs.sequence == rhs.sequence
        }
    }

    private var heap = MinHeap<Entry>()
    private var sequenceCounter = 0

    public init() {}

    public var count: Int { heap.count }
    public var isEmpty: Bool { heap.isEmpty }

    public mutating func enqueue(_ payload: Payload, priority: Int) {
        sequenceCounter += 1
        heap.insert(Entry(priority: priority, sequence: sequenceCounter, payload: payload))
    }

    public mutating func dequeue() -> Payload? {
        heap.extractMin()?.payload
    }
}
