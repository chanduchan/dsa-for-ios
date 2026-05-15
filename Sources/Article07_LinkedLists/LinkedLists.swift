import Foundation

// MARK: - Singly-linked list

public final class ListNode<T> {
    public var value: T
    public var next: ListNode<T>?

    public init(_ value: T, next: ListNode<T>? = nil) {
        self.value = value
        self.next = next
    }
}

public final class LinkedList<T> {
    public var head: ListNode<T>?
    public var tail: ListNode<T>?
    public private(set) var count = 0

    public init() {}

    public func append(_ value: T) {
        let node = ListNode(value)
        if let tail = tail {
            tail.next = node
        } else {
            head = node
        }
        tail = node
        count += 1
    }

    public func prepend(_ value: T) {
        let node = ListNode(value, next: head)
        head = node
        if tail == nil { tail = node }
        count += 1
    }

    public func toArray() -> [T] {
        var result: [T] = []
        var current = head
        while let node = current {
            result.append(node.value)
            current = node.next
        }
        return result
    }
}

// MARK: - Problem 1: Reverse a linked list

public func reverse<T>(_ head: ListNode<T>?) -> ListNode<T>? {
    var previous: ListNode<T>? = nil
    var current = head

    while let node = current {
        let nextNode = node.next
        node.next = previous
        previous = node
        current = nextNode
    }

    return previous
}

// MARK: - Problem 2: Floyd's cycle detection

public func detectCycle<T>(_ head: ListNode<T>?) -> ListNode<T>? {
    var slow = head
    var fast = head

    while fast != nil && fast?.next != nil {
        slow = slow?.next
        fast = fast?.next?.next
        if slow === fast {
            var walker = head
            while walker !== slow {
                walker = walker?.next
                slow = slow?.next
            }
            return walker
        }
    }
    return nil
}

// MARK: - Problem 3: Doubly-linked list (LRU spine)

public final class DLLNode<T> {
    public var value: T
    public var next: DLLNode<T>?
    public weak var prev: DLLNode<T>?

    public init(_ value: T) { self.value = value }
}

public final class DoublyLinkedList<T> {
    public private(set) var head: DLLNode<T>?
    public private(set) var tail: DLLNode<T>?
    public private(set) var count = 0

    public init() {}

    public func prependNode(_ node: DLLNode<T>) {
        node.next = head
        node.prev = nil
        head?.prev = node
        head = node
        if tail == nil { tail = node }
        count += 1
    }

    public func remove(_ node: DLLNode<T>) {
        let prev = node.prev
        let next = node.next
        prev?.next = next
        next?.prev = prev
        if head === node { head = next }
        if tail === node { tail = prev }
        node.next = nil
        node.prev = nil
        count -= 1
    }

    public func moveToFront(_ node: DLLNode<T>) {
        guard head !== node else { return }
        remove(node)
        prependNode(node)
    }

    @discardableResult
    public func removeLast() -> DLLNode<T>? {
        guard let tail = tail else { return nil }
        remove(tail)
        return tail
    }
}
