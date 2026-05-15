import XCTest
@testable import Article02_Hashing

final class HashingTests: XCTestCase {

    func test_twoSum_basic() {
        XCTAssertEqual(twoSum([2, 7, 11, 15], 9), [0, 1])
    }

    func test_twoSum_matchesNaive_onRandomInputs() {
        for _ in 0..<50 {
            let count = Int.random(in: 2...20)
            let nums = (0..<count).map { _ in Int.random(in: -10...10) }
            let target = Int.random(in: -20...20)
            let fast = twoSum(nums, target)
            let slow = twoSumNaive(nums, target)
            // Both must produce a valid pair (or both empty).
            XCTAssertEqual(fast.isEmpty, slow.isEmpty)
            if !fast.isEmpty {
                XCTAssertEqual(nums[fast[0]] + nums[fast[1]], target)
            }
        }
    }

    func test_groupAnagrams_basic() {
        let groups = groupAnagrams(["eat", "tea", "tan", "ate", "nat", "bat"])
        let sorted = groups.map { $0.sorted() }.sorted { $0.first ?? "" < $1.first ?? "" }
        XCTAssertEqual(sorted, [["ate", "eat", "tea"], ["bat"], ["nat", "tan"]])
    }

    func test_layoutCache_returnsCachedHeight() {
        let cache = LayoutCache()
        var computeCount = 0
        let key = LayoutKey(text: "hi", fontName: "SF", fontSize: 12, availableWidth: 100)
        let h1 = cache.height(for: key) { computeCount += 1; return 42 }
        let h2 = cache.height(for: key) { computeCount += 1; return 99 }
        XCTAssertEqual(h1, 42)
        XCTAssertEqual(h2, 42)
        XCTAssertEqual(computeCount, 1)
    }

    func test_cartItem_correctHashableEnforcesUniqueness() {
        let id = UUID()
        let a = CartItem(id: id, name: "Apples", quantity: 1)
        let b = CartItem(id: id, name: "Apples", quantity: 5)
        var set: Set<CartItem> = []
        set.insert(a)
        set.insert(b)
        XCTAssertEqual(set.count, 1, "Same id ⇒ same hash ⇒ deduplicated")
    }
}
