import XCTest
@testable import Article12_BinarySearch

final class BinarySearchTests: XCTestCase {

    func test_binarySearch_basic() {
        XCTAssertEqual(binarySearch([-1, 0, 3, 5, 9, 12], 9), 4)
        XCTAssertEqual(binarySearch([-1, 0, 3, 5, 9, 12], 2), -1)
        XCTAssertEqual(binarySearch([], 1), -1)
        XCTAssertEqual(binarySearch([1], 1), 0)
    }

    func test_binarySearch_matchesLinear_onRandomInputs() {
        for _ in 0..<50 {
            let count = Int.random(in: 0...30)
            let nums = (0..<count).map { _ in Int.random(in: 0...10) }.sorted()
            let target = Int.random(in: 0...10)
            let bs = binarySearch(nums, target)
            let linear = nums.firstIndex(of: target) ?? -1
            // Both must agree on presence; index may differ for duplicates,
            // so check via value.
            XCTAssertEqual(bs == -1, linear == -1)
            if bs != -1 { XCTAssertEqual(nums[bs], target) }
        }
    }

    func test_lowerBound() {
        XCTAssertEqual(lowerBound([1, 2, 4, 4, 5], 4), 2)
        XCTAssertEqual(lowerBound([1, 2, 4, 4, 5], 3), 2)
        XCTAssertEqual(lowerBound([1, 2, 4, 4, 5], 0), 0)
        XCTAssertEqual(lowerBound([1, 2, 4, 4, 5], 6), 5)
    }

    func test_upperBound() {
        XCTAssertEqual(upperBound([1, 2, 4, 4, 5], 4), 4)
        XCTAssertEqual(upperBound([1, 2, 4, 4, 5], 5), 5)
        XCTAssertEqual(upperBound([1, 2, 4, 4, 5], 0), 0)
    }

    func test_searchRotated_basic() {
        XCTAssertEqual(searchRotated([4, 5, 6, 7, 0, 1, 2], 0), 4)
        XCTAssertEqual(searchRotated([4, 5, 6, 7, 0, 1, 2], 3), -1)
        XCTAssertEqual(searchRotated([1], 0), -1)
    }

    func test_cumulativeLayout_indexAtOffset() {
        let layout = CumulativeLayout(cellHeights: [10, 20, 30, 40])
        XCTAssertEqual(layout.indexAtOffset(0), 0)
        XCTAssertEqual(layout.indexAtOffset(9), 0)
        XCTAssertEqual(layout.indexAtOffset(10), 1)
        XCTAssertEqual(layout.indexAtOffset(29), 1)
        XCTAssertEqual(layout.indexAtOffset(30), 2)
        XCTAssertEqual(layout.indexAtOffset(99), 3)
        XCTAssertNil(layout.indexAtOffset(100))
        XCTAssertNil(layout.indexAtOffset(-1))
    }

    func test_cumulativeLayout_empty() {
        let layout = CumulativeLayout(cellHeights: [])
        XCTAssertEqual(layout.totalHeight, 0)
        XCTAssertNil(layout.indexAtOffset(0))
    }
}
