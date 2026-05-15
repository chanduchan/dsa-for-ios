import XCTest
@testable import Article04_SlidingWindow

final class SlidingWindowTests: XCTestCase {

    func test_findMaxAverage_basic() {
        XCTAssertEqual(findMaxAverage([1, 12, -5, -6, 50, 3], 4), 12.75, accuracy: 1e-9)
    }

    func test_findMaxAverage_matchesNaive() {
        for _ in 0..<30 {
            let count = Int.random(in: 1...30)
            let nums = (0..<count).map { _ in Int.random(in: -10...10) }
            let k = Int.random(in: 1...count)
            XCTAssertEqual(findMaxAverage(nums, k), findMaxAverageNaive(nums, k), accuracy: 1e-9)
        }
    }

    func test_lengthOfLongestSubstring_basic() {
        XCTAssertEqual(lengthOfLongestSubstring("abcabcbb"), 3)
        XCTAssertEqual(lengthOfLongestSubstring("bbbbb"), 1)
        XCTAssertEqual(lengthOfLongestSubstring("pwwkew"), 3)
        XCTAssertEqual(lengthOfLongestSubstring(""), 0)
    }

    func test_rateLimiter_acceptsUpToLimit() {
        let limiter = RateLimiter(limit: 3, per: 60)
        let now = Date()
        XCTAssertTrue(limiter.tryAcquire(now: now))
        XCTAssertTrue(limiter.tryAcquire(now: now))
        XCTAssertTrue(limiter.tryAcquire(now: now))
        XCTAssertFalse(limiter.tryAcquire(now: now), "4th call within window should be rejected")
    }

    func test_rateLimiter_recoversAfterWindow() {
        let limiter = RateLimiter(limit: 1, per: 10)
        let now = Date()
        XCTAssertTrue(limiter.tryAcquire(now: now))
        XCTAssertFalse(limiter.tryAcquire(now: now.addingTimeInterval(1)))
        XCTAssertTrue(limiter.tryAcquire(now: now.addingTimeInterval(20)))
    }
}
