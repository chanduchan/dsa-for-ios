import XCTest
@testable import Article10_BFSDFS

final class BFSDFSTests: XCTestCase {

    private func makeSampleTree() -> GenericTreeNode<String> {
        // root
        // ├── a
        // │   └── a.1
        // └── b
        return GenericTreeNode("root", children: [
            GenericTreeNode("a", children: [GenericTreeNode("a.1")]),
            GenericTreeNode("b")
        ])
    }

    func test_dfs_visitsInDepthFirstOrder() {
        let root = makeSampleTree()
        var visited: [String] = []
        dfs(root) { visited.append($0) }
        XCTAssertEqual(visited, ["root", "a", "a.1", "b"])
    }

    func test_dfsIterative_matchesRecursive() {
        let root = makeSampleTree()
        var a: [String] = []; var b: [String] = []
        dfs(root) { a.append($0) }
        dfsIterative(root) { b.append($0) }
        XCTAssertEqual(a, b)
    }

    func test_bfs_visitsLevelByLevel() {
        let root = makeSampleTree()
        var visited: [String] = []
        bfs(root) { visited.append($0) }
        XCTAssertEqual(visited, ["root", "a", "b", "a.1"])
    }

    func test_levelOrder_basic() {
        // Tree:    3
        //         / \
        //        9  20
        //           /  \
        //          15   7
        let root = BinaryNode(3,
            left: BinaryNode(9),
            right: BinaryNode(20,
                left: BinaryNode(15),
                right: BinaryNode(7)
            )
        )
        XCTAssertEqual(levelOrder(root), [[3], [9, 20], [15, 7]])
    }

    func test_shortestPath_simpleGraph() {
        struct StaticGraph: ScreenGraph {
            let edges: [Screen: [Screen]]
            func transitions(from screen: Screen) -> [Screen] {
                edges[screen] ?? []
            }
        }
        let graph = StaticGraph(edges: [
            .home: [.inbox, .settings],
            .inbox: [.thread(id: "T1")],
            .thread(id: "T1"): [.message(threadId: "T1", msgId: "M1")],
            .settings: []
        ])
        let path = shortestPath(
            from: .home,
            to: .message(threadId: "T1", msgId: "M1"),
            in: graph
        )
        XCTAssertEqual(path?.count, 4)
        XCTAssertEqual(path?.first, .home)
        XCTAssertEqual(path?.last, .message(threadId: "T1", msgId: "M1"))
    }

    func test_shortestPath_unreachable() {
        struct StaticGraph: ScreenGraph {
            func transitions(from screen: Screen) -> [Screen] { [] }
        }
        let path = shortestPath(from: .home, to: .settings, in: StaticGraph())
        XCTAssertNil(path)
    }
}
