import XCTest
@testable import Article01_Arrays

final class ArraysTests: XCTestCase {

    func test_removeDuplicates_emptyArray() {
        var nums: [Int] = []
        XCTAssertEqual(removeDuplicates(&nums), 0)
    }

    func test_removeDuplicates_basic() {
        var nums = [1, 1, 2, 2, 3]
        let k = removeDuplicates(&nums)
        XCTAssertEqual(k, 3)
        XCTAssertEqual(Array(nums.prefix(k)), [1, 2, 3])
    }

    func test_removeDuplicates_allUnique() {
        var nums = [1, 2, 3, 4, 5]
        let k = removeDuplicates(&nums)
        XCTAssertEqual(k, 5)
        XCTAssertEqual(Array(nums.prefix(k)), [1, 2, 3, 4, 5])
    }

    func test_removeDuplicates_matchesNaive_onRandomInputs() {
        for _ in 0..<100 {
            let count = Int.random(in: 0...30)
            var nums = (0..<count).map { _ in Int.random(in: 0...5) }.sorted()
            var naive = nums
            let k1 = removeDuplicates(&nums)
            let k2 = removeDuplicatesNaive(&naive)
            XCTAssertEqual(Array(nums.prefix(k1)), naive)
            XCTAssertEqual(k1, k2)
        }
    }

    func test_productExceptSelf_basic() {
        XCTAssertEqual(productExceptSelf([1, 2, 3, 4]), [24, 12, 8, 6])
    }

    func test_productExceptSelf_withZero() {
        XCTAssertEqual(productExceptSelf([-1, 1, 0, -3, 3]), [0, 0, 9, 0, 0])
    }

    func test_processQueue_indexBasedVisitsEveryElement() {
        let notifications = (0..<1000).map { _ in PushNotification() }
        var seen: [UUID] = []
        processQueue(notifications) { seen.append($0.id) }
        XCTAssertEqual(seen, notifications.map { $0.id })
    }

    func test_processQueueNaive_matchesProcessQueue() {
        let notifications = (0..<200).map { _ in PushNotification() }
        var fast: [UUID] = []
        var slow: [UUID] = []
        processQueue(notifications) { fast.append($0.id) }
        processQueueNaive(notifications) { slow.append($0.id) }
        XCTAssertEqual(fast, slow)
    }
}
