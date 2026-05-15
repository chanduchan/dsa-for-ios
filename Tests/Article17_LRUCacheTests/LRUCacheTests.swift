import XCTest
@testable import Article17_LRUCache

final class LRUCacheTests: XCTestCase {

    func test_setAndGet_basic() async {
        let cache = LRUImageCache<String, Int>(countLimit: 3)
        await cache.setObject(1, forKey: "a")
        await cache.setObject(2, forKey: "b")
        let a = await cache.object(forKey: "a")
        XCTAssertEqual(a, 1)
        let missing = await cache.object(forKey: "missing")
        XCTAssertNil(missing)
    }

    func test_evictsByCountLimit() async {
        let cache = LRUImageCache<String, Int>(countLimit: 2)
        await cache.setObject(1, forKey: "a")
        await cache.setObject(2, forKey: "b")
        await cache.setObject(3, forKey: "c")  // evicts "a"
        let aValue = await cache.object(forKey: "a")
        let bValue = await cache.object(forKey: "b")
        let cValue = await cache.object(forKey: "c")
        XCTAssertNil(aValue)
        XCTAssertEqual(bValue, 2)
        XCTAssertEqual(cValue, 3)
        let count = await cache.count
        XCTAssertEqual(count, 2)
    }

    func test_evictsByCostLimit() async {
        let cache = LRUImageCache<String, Int>(costLimit: 10)
        await cache.setObject(1, forKey: "a", cost: 5)
        await cache.setObject(2, forKey: "b", cost: 5)
        await cache.setObject(3, forKey: "c", cost: 5)  // total 15 > 10, evict LRU "a"
        let aValue = await cache.object(forKey: "a")
        let totalCost = await cache.totalCost
        XCTAssertNil(aValue)
        XCTAssertLessThanOrEqual(totalCost, 10)
    }

    func test_accessMovesToFront() async {
        let cache = LRUImageCache<String, Int>(countLimit: 2)
        await cache.setObject(1, forKey: "a")
        await cache.setObject(2, forKey: "b")
        // Touch "a" so it's most-recent.
        _ = await cache.object(forKey: "a")
        // Adding a third should now evict "b", not "a".
        await cache.setObject(3, forKey: "c")
        let aValue = await cache.object(forKey: "a")
        let bValue = await cache.object(forKey: "b")
        XCTAssertEqual(aValue, 1)
        XCTAssertNil(bValue)
    }

    func test_removeObject() async {
        let cache = LRUImageCache<String, Int>()
        await cache.setObject(1, forKey: "a")
        await cache.removeObject(forKey: "a")
        let aValue = await cache.object(forKey: "a")
        XCTAssertNil(aValue)
    }

    func test_removeAll() async {
        let cache = LRUImageCache<String, Int>()
        await cache.setObject(1, forKey: "a")
        await cache.setObject(2, forKey: "b")
        await cache.removeAll()
        let count = await cache.count
        XCTAssertEqual(count, 0)
    }

    func test_updatingExistingKeyDoesNotGrowCount() async {
        let cache = LRUImageCache<String, Int>()
        await cache.setObject(1, forKey: "a")
        await cache.setObject(2, forKey: "a")
        let count = await cache.count
        let value = await cache.object(forKey: "a")
        XCTAssertEqual(count, 1)
        XCTAssertEqual(value, 2)
    }
}
