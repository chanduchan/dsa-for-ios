import XCTest
@testable import Article11_Heaps

final class HeapsTests: XCTestCase {

    func test_minHeap_extractsInAscendingOrder() {
        var heap = MinHeap<Int>()
        for v in [5, 3, 8, 1, 9, 2, 7] {
            heap.insert(v)
        }
        var result: [Int] = []
        while let v = heap.extractMin() { result.append(v) }
        XCTAssertEqual(result, [1, 2, 3, 5, 7, 8, 9])
    }

    func test_minHeap_empty() {
        var heap = MinHeap<Int>()
        XCTAssertTrue(heap.isEmpty)
        XCTAssertNil(heap.extractMin())
        XCTAssertNil(heap.min)
    }

    func test_minHeap_acts_as_heap_sort_on_random_input() {
        for _ in 0..<10 {
            let count = Int.random(in: 0...50)
            let input = (0..<count).map { _ in Int.random(in: -100...100) }
            var heap = MinHeap<Int>()
            for v in input { heap.insert(v) }
            var sorted: [Int] = []
            while let v = heap.extractMin() { sorted.append(v) }
            XCTAssertEqual(sorted, input.sorted())
        }
    }

    func test_findKthLargest_basic() {
        XCTAssertEqual(findKthLargest([3, 2, 1, 5, 6, 4], 2), 5)
        XCTAssertEqual(findKthLargest([3, 2, 3, 1, 2, 4, 5, 5, 6], 4), 4)
    }

    func test_topKFrequent_basic() {
        let result = topKFrequent([1, 1, 1, 2, 2, 3], 2).sorted()
        XCTAssertEqual(result, [1, 2])
    }

    func test_heapScheduler_priorityOrderWithFIFO() {
        var scheduler = HeapScheduler<String>()
        scheduler.enqueue("low", priority: 1)
        scheduler.enqueue("high-1", priority: 10)
        scheduler.enqueue("mid", priority: 5)
        scheduler.enqueue("high-2", priority: 10)

        XCTAssertEqual(scheduler.dequeue(), "high-1")
        XCTAssertEqual(scheduler.dequeue(), "high-2")
        XCTAssertEqual(scheduler.dequeue(), "mid")
        XCTAssertEqual(scheduler.dequeue(), "low")
        XCTAssertNil(scheduler.dequeue())
    }
}
