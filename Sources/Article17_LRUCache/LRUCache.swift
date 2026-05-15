import Foundation

// MARK: - Cache node (doubly-linked, weak prev)

public final class CacheNode<Key: Hashable, Value> {
    public let key: Key
    public var value: Value
    public var cost: Int
    public var next: CacheNode<Key, Value>?
    public weak var prev: CacheNode<Key, Value>?

    public init(key: Key, value: Value, cost: Int) {
        self.key = key
        self.value = value
        self.cost = cost
    }
}

// MARK: - LRU cache (actor for thread safety)

public actor LRUImageCache<Key: Hashable, Value> {
    private var map: [Key: CacheNode<Key, Value>] = [:]
    private var head: CacheNode<Key, Value>?
    private var tail: CacheNode<Key, Value>?

    public private(set) var totalCost: Int = 0
    public let costLimit: Int
    public let countLimit: Int

    public init(countLimit: Int = .max, costLimit: Int = .max) {
        self.countLimit = countLimit
        self.costLimit = costLimit
    }

    public var count: Int { map.count }

    // MARK: - Public API

    public func object(forKey key: Key) -> Value? {
        guard let node = map[key] else { return nil }
        moveToFront(node)
        return node.value
    }

    public func setObject(_ value: Value, forKey key: Key, cost: Int = 0) {
        if let node = map[key] {
            totalCost -= node.cost
            node.value = value
            node.cost = cost
            totalCost += cost
            moveToFront(node)
        } else {
            let node = CacheNode(key: key, value: value, cost: cost)
            map[key] = node
            prependNode(node)
            totalCost += cost
        }
        evictIfNeeded()
    }

    public func removeObject(forKey key: Key) {
        guard let node = map[key] else { return }
        removeNode(node)
        totalCost -= node.cost
        map.removeValue(forKey: key)
    }

    public func removeAll() {
        map.removeAll(keepingCapacity: true)
        head = nil
        tail = nil
        totalCost = 0
    }

    public func evictHalf() {
        let target = map.count / 2
        for _ in 0..<target {
            guard let lru = tail else { return }
            removeNode(lru)
            map.removeValue(forKey: lru.key)
            totalCost -= lru.cost
        }
    }

    // MARK: - DLL helpers

    private func prependNode(_ node: CacheNode<Key, Value>) {
        node.next = head
        node.prev = nil
        head?.prev = node
        head = node
        if tail == nil { tail = node }
    }

    private func removeNode(_ node: CacheNode<Key, Value>) {
        let prev = node.prev
        let next = node.next
        prev?.next = next
        next?.prev = prev
        if head === node { head = next }
        if tail === node { tail = prev }
        node.next = nil
        node.prev = nil
    }

    private func moveToFront(_ node: CacheNode<Key, Value>) {
        guard head !== node else { return }
        removeNode(node)
        prependNode(node)
    }

    private func evictIfNeeded() {
        while map.count > countLimit || totalCost > costLimit {
            guard let lru = tail else { return }
            removeNode(lru)
            map.removeValue(forKey: lru.key)
            totalCost -= lru.cost
        }
    }
}
