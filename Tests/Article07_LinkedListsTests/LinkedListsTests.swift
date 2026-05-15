import XCTest
@testable import Article07_LinkedLists

final class LinkedListsTests: XCTestCase {

    private func makeList(_ values: [Int]) -> ListNode<Int>? {
        var head: ListNode<Int>? = nil
        for v in values.reversed() {
            head = ListNode(v, next: head)
        }
        return head
    }

    private func toArray(_ head: ListNode<Int>?) -> [Int] {
        var result: [Int] = []
        var current = head
        while let node = current {
            result.append(node.value)
            current = node.next
        }
        return result
    }

    func test_linkedList_appendAndPrepend() {
        let list = LinkedList<Int>()
        list.append(1); list.append(2); list.prepend(0)
        XCTAssertEqual(list.toArray(), [0, 1, 2])
        XCTAssertEqual(list.count, 3)
    }

    func test_reverse_basic() {
        let head = makeList([1, 2, 3, 4, 5])
        let reversed = reverse(head)
        XCTAssertEqual(toArray(reversed), [5, 4, 3, 2, 1])
    }

    func test_reverse_empty() {
        let head: ListNode<Int>? = nil
        XCTAssertNil(reverse(head))
    }

    func test_reverse_singleNode() {
        let head = makeList([42])
        XCTAssertEqual(toArray(reverse(head)), [42])
    }

    func test_detectCycle_noCycle() {
        let head = makeList([1, 2, 3, 4])
        XCTAssertNil(detectCycle(head))
    }

    func test_detectCycle_withCycle() {
        let n4 = ListNode(4)
        let n3 = ListNode(3, next: n4)
        let n2 = ListNode(2, next: n3)
        let n1 = ListNode(1, next: n2)
        n4.next = n2          // cycle entry is n2

        let cycleStart = detectCycle(n1)
        XCTAssertTrue(cycleStart === n2)
    }

    func test_doublyLinkedList_moveToFront() {
        let list = DoublyLinkedList<Int>()
        let a = DLLNode(1); let b = DLLNode(2); let c = DLLNode(3)
        list.prependNode(c); list.prependNode(b); list.prependNode(a)
        // List is: a -> b -> c

        list.moveToFront(c)
        // Now: c -> a -> b

        XCTAssertEqual(list.head?.value, 3)
        XCTAssertEqual(list.tail?.value, 2)
        XCTAssertEqual(list.count, 3)
    }

    func test_doublyLinkedList_removeLast() {
        let list = DoublyLinkedList<Int>()
        let a = DLLNode(1); let b = DLLNode(2)
        list.prependNode(b); list.prependNode(a)

        let removed = list.removeLast()
        XCTAssertEqual(removed?.value, 2)
        XCTAssertEqual(list.count, 1)
        XCTAssertTrue(list.head === a)
        XCTAssertTrue(list.tail === a)
    }
}
