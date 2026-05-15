import XCTest
@testable import Article03_TwoPointers

final class TwoPointersTests: XCTestCase {

    func test_isPalindrome_basic() {
        XCTAssertTrue(isPalindrome("A man, a plan, a canal: Panama"))
        XCTAssertFalse(isPalindrome("race a car"))
        XCTAssertTrue(isPalindrome(""))
        XCTAssertTrue(isPalindrome(" "))
    }

    func test_isPalindrome_matchesNaive_onRandomInputs() {
        let pool = Array("abcDE 123!?@")
        for _ in 0..<50 {
            let length = Int.random(in: 0...20)
            let s = String((0..<length).map { _ in pool.randomElement()! })
            XCTAssertEqual(isPalindrome(s), isPalindromeNaive(s), "Mismatch for: '\(s)'")
        }
    }

    func test_maxArea_classicExample() {
        XCTAssertEqual(maxArea([1, 8, 6, 2, 5, 4, 8, 3, 7]), 49)
    }

    func test_maxArea_smallInputs() {
        XCTAssertEqual(maxArea([1, 1]), 1)
        XCTAssertEqual(maxArea([4, 3, 2, 1, 4]), 16)
    }

    func test_merge_preservesOrderAndDedupes() {
        let now = Date()
        let m1 = ChatMessage(timestamp: now.addingTimeInterval(0), body: "a")
        let m2 = ChatMessage(timestamp: now.addingTimeInterval(1), body: "b")
        let m3 = ChatMessage(timestamp: now.addingTimeInterval(2), body: "c")
        let m4 = ChatMessage(id: m2.id, timestamp: now.addingTimeInterval(1), body: "b-dup")

        let merged = merge(local: [m1, m2], remote: [m3, m4])
        XCTAssertEqual(merged.count, 3)
        XCTAssertEqual(merged.map { $0.timestamp }, [m1.timestamp, m2.timestamp, m3.timestamp])
    }

    func test_merge_oneEmpty() {
        let now = Date()
        let m = ChatMessage(timestamp: now, body: "x")
        XCTAssertEqual(merge(local: [m], remote: []).count, 1)
        XCTAssertEqual(merge(local: [], remote: [m]).count, 1)
        XCTAssertEqual(merge(local: [], remote: []).count, 0)
    }
}
