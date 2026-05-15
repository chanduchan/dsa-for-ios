import XCTest
@testable import Article06_Queues

final class QueuesTests: XCTestCase {

    func test_stackQueue_FIFO() {
        let q = StackQueue<Int>()
        q.enqueue(1); q.enqueue(2); q.enqueue(3)
        XCTAssertEqual(q.peek(), 1)
        XCTAssertEqual(q.dequeue(), 1)
        XCTAssertEqual(q.dequeue(), 2)
        XCTAssertEqual(q.peek(), 3)
        q.enqueue(4)
        XCTAssertEqual(q.dequeue(), 3)
        XCTAssertEqual(q.dequeue(), 4)
        XCTAssertNil(q.dequeue())
    }

    func test_circularQueue_fillAndDrain() {
        let q = CircularQueue<Int>(capacity: 3)
        XCTAssertTrue(q.enqueue(1))
        XCTAssertTrue(q.enqueue(2))
        XCTAssertTrue(q.enqueue(3))
        XCTAssertFalse(q.enqueue(4), "Should reject when full")

        XCTAssertEqual(q.dequeue(), 1)
        XCTAssertTrue(q.enqueue(4))
        XCTAssertEqual(q.dequeue(), 2)
        XCTAssertEqual(q.dequeue(), 3)
        XCTAssertEqual(q.dequeue(), 4)
        XCTAssertNil(q.dequeue())
    }

    func test_circularQueue_wrapAround() {
        let q = CircularQueue<Int>(capacity: 2)
        q.enqueue(1); q.dequeue()
        q.enqueue(2); q.enqueue(3)        // tail wraps
        XCTAssertEqual(q.dequeue(), 2)
        XCTAssertEqual(q.dequeue(), 3)
    }

    func test_priorityQueue_higherPriorityFirst() {
        var pq = PriorityQueue<String>()
        pq.enqueue("low",  priority: 1)
        pq.enqueue("high", priority: 10)
        pq.enqueue("mid",  priority: 5)
        XCTAssertEqual(pq.dequeue(), "high")
        XCTAssertEqual(pq.dequeue(), "mid")
        XCTAssertEqual(pq.dequeue(), "low")
        XCTAssertNil(pq.dequeue())
    }

    func test_priorityQueue_fifoWithinPriority() {
        var pq = PriorityQueue<String>()
        pq.enqueue("first",  priority: 5)
        pq.enqueue("second", priority: 5)
        pq.enqueue("third",  priority: 5)
        XCTAssertEqual(pq.dequeue(), "first")
        XCTAssertEqual(pq.dequeue(), "second")
        XCTAssertEqual(pq.dequeue(), "third")
    }
}
