import XCTest
@testable import Article14_DynamicProgramming

final class DynamicProgrammingTests: XCTestCase {

    func test_rob_basic() {
        XCTAssertEqual(rob([1, 2, 3, 1]), 4)
        XCTAssertEqual(rob([2, 7, 9, 3, 1]), 12)
        XCTAssertEqual(rob([]), 0)
        XCTAssertEqual(rob([5]), 5)
    }

    func test_rob_threeImplementationsAgree() {
        for _ in 0..<30 {
            let count = Int.random(in: 0...20)
            let nums = (0..<count).map { _ in Int.random(in: 0...100) }
            let r1 = rob(nums)
            let r2 = robBottomUp(nums)
            let r3 = robOptimal(nums)
            XCTAssertEqual(r1, r2)
            XCTAssertEqual(r1, r3)
        }
    }

    func test_coinChange_basic() {
        XCTAssertEqual(coinChange([1, 2, 5], 11), 3)        // 5+5+1
        XCTAssertEqual(coinChange([2], 3), -1)
        XCTAssertEqual(coinChange([1], 0), 0)
    }

    func test_coinChange_nonGreedyCase() {
        // Greedy gives 3 (4+1+1); DP must find 2 (3+3).
        XCTAssertEqual(coinChange([1, 3, 4], 6), 2)
    }

    func test_masonryLayout_assignsToShortestColumn() {
        let layout = MasonryLayout(columnCount: 2, columnWidth: 100, spacing: 0)
        let frames = layout.compute(imageHeights: [50, 200, 30, 30])
        // Image 1 → column 0 (y=0); image 2 → column 1 (y=0);
        // image 3 → column 0 (y=50, shorter); image 4 → column 0 (y=80).
        XCTAssertEqual(frames[0].x, 0)
        XCTAssertEqual(frames[1].x, 100)
        XCTAssertEqual(frames[2].x, 0)
        XCTAssertEqual(frames[2].y, 50)
        XCTAssertEqual(frames[3].x, 0)
        XCTAssertEqual(frames[3].y, 80)
    }

    func test_masonryLayout_totalHeight() {
        let layout = MasonryLayout(columnCount: 2, columnWidth: 100, spacing: 0)
        let total = layout.totalHeight(for: [100, 100, 100])
        // Column 0: 100 + 100 = 200; column 1: 100. Max = 200.
        XCTAssertEqual(total, 200)
    }
}
