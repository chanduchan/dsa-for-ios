import XCTest
@testable import Article15_Graphs

final class GraphsTests: XCTestCase {

    func test_numIslands_basic() {
        let grid: [[Character]] = [
            ["1","1","1","1","0"],
            ["1","1","0","1","0"],
            ["1","1","0","0","0"],
            ["0","0","0","0","0"]
        ]
        XCTAssertEqual(numIslands(grid), 1)
    }

    func test_numIslands_multiple() {
        let grid: [[Character]] = [
            ["1","1","0","0","0"],
            ["1","1","0","0","0"],
            ["0","0","1","0","0"],
            ["0","0","0","1","1"]
        ]
        XCTAssertEqual(numIslands(grid), 3)
    }

    func test_numIslands_emptyGrid() {
        XCTAssertEqual(numIslands([]), 0)
    }

    func test_canFinish_feasible() {
        XCTAssertTrue(canFinish(2, [[1, 0]]))
        XCTAssertTrue(canFinish(4, [[1, 0], [2, 0], [3, 1], [3, 2]]))
    }

    func test_canFinish_cycle() {
        XCTAssertFalse(canFinish(2, [[1, 0], [0, 1]]))
    }

    func test_canFinish_noPrereqs() {
        XCTAssertTrue(canFinish(5, []))
    }

    func test_shortestWeightedPath_basic() {
        struct StaticGraph: WeightedGraph {
            let edges: [String: [WeightedTransition]]
            func transitions(from node: String) -> [WeightedTransition] {
                edges[node] ?? []
            }
        }
        // A → B (cost 5), A → C (cost 1), C → B (cost 1)
        // Cheapest A → B is A → C → B (cost 2).
        let g = StaticGraph(edges: [
            "A": [WeightedTransition(to: "B", cost: 5), WeightedTransition(to: "C", cost: 1)],
            "C": [WeightedTransition(to: "B", cost: 1)]
        ])
        let result = shortestWeightedPath(from: "A", to: "B", in: g)
        XCTAssertEqual(result?.cost, 2)
        XCTAssertEqual(result?.path, ["A", "C", "B"])
    }

    func test_shortestWeightedPath_unreachable() {
        struct StaticGraph: WeightedGraph {
            func transitions(from node: String) -> [WeightedTransition] { [] }
        }
        XCTAssertNil(shortestWeightedPath(from: "A", to: "B", in: StaticGraph()))
    }
}
