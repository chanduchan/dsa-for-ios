import XCTest
@testable import Article09_Trees

final class TreesTests: XCTestCase {

    private func makeBalancedBST() -> TreeNode {
        // Tree:    5
        //         / \
        //        3   7
        //       / \   \
        //      1   4   9
        return TreeNode(5,
            left: TreeNode(3,
                left: TreeNode(1),
                right: TreeNode(4)
            ),
            right: TreeNode(7,
                right: TreeNode(9)
            )
        )
    }

    func test_maxDepth_nilTree() {
        XCTAssertEqual(maxDepth(nil), 0)
    }

    func test_maxDepth_singleNode() {
        XCTAssertEqual(maxDepth(TreeNode(1)), 1)
    }

    func test_maxDepth_balancedTree() {
        XCTAssertEqual(maxDepth(makeBalancedBST()), 3)
    }

    func test_maxDepth_degenerate() {
        let root = TreeNode(1,
            left: TreeNode(2,
                left: TreeNode(3,
                    left: TreeNode(4)
                )
            )
        )
        XCTAssertEqual(maxDepth(root), 4)
    }

    func test_isValidBST_valid() {
        XCTAssertTrue(isValidBST(makeBalancedBST()))
    }

    func test_isValidBST_invalidSubtree() {
        // Locally OK at every parent, but 4 < 5 violates the right-subtree rule.
        let root = TreeNode(5,
            left: TreeNode(3),
            right: TreeNode(10,
                left: TreeNode(4),
                right: TreeNode(15)
            )
        )
        XCTAssertFalse(isValidBST(root))
    }

    func test_isValidBST_duplicateNotAllowed() {
        let root = TreeNode(5,
            left: TreeNode(5)
        )
        XCTAssertFalse(isValidBST(root))
    }

    func test_inOrder_producesAscendingForBST() {
        XCTAssertEqual(inOrderValues(makeBalancedBST()), [1, 3, 4, 5, 7, 9])
    }

    func test_debugTree_indentedOutput() {
        struct Node: DebugTreeNode {
            let debugLabel: String
            let children: [Node]
        }
        let tree = Node(debugLabel: "root", children: [
            Node(debugLabel: "a", children: [
                Node(debugLabel: "a.1", children: [])
            ]),
            Node(debugLabel: "b", children: [])
        ])
        let expected = """
        root
          a
            a.1
          b

        """
        XCTAssertEqual(debugTree(tree), expected)
    }
}
