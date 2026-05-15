import XCTest
@testable import Article08_Recursion

final class RecursionTests: XCTestCase {

    func test_fib_baseCases() {
        XCTAssertEqual(fib(0), 0)
        XCTAssertEqual(fib(1), 1)
    }

    func test_fib_matchesIterative() {
        for n in 0...30 {
            XCTAssertEqual(fib(n), fibIterative(n), "Mismatch at n=\(n)")
        }
    }

    func test_fib_matchesNaive_smallN() {
        for n in 0...15 {
            XCTAssertEqual(fib(n), fibNaive(n), "Mismatch at n=\(n)")
        }
    }

    func test_uniquePaths_basic() {
        XCTAssertEqual(uniquePaths(3, 7), 28)
        XCTAssertEqual(uniquePaths(3, 2), 3)
        XCTAssertEqual(uniquePaths(1, 1), 1)
    }

    func test_uniquePaths_matchesNaive_smallGrids() {
        for m in 1...6 {
            for n in 1...6 {
                XCTAssertEqual(uniquePaths(m, n), uniquePathsNaive(m, n), "Mismatch at (m=\(m), n=\(n))")
            }
        }
    }
}
