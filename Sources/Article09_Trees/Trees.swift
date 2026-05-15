import Foundation

// MARK: - Binary tree node

public final class TreeNode {
    public var value: Int
    public var left: TreeNode?
    public var right: TreeNode?

    public init(_ value: Int, left: TreeNode? = nil, right: TreeNode? = nil) {
        self.value = value
        self.left = left
        self.right = right
    }
}

// MARK: - Problem 1: Maximum Depth

public func maxDepth(_ root: TreeNode?) -> Int {
    guard let root = root else { return 0 }
    return 1 + max(maxDepth(root.left), maxDepth(root.right))
}

// MARK: - Problem 2: Validate BST

public func isValidBST(_ root: TreeNode?) -> Bool {
    func validate(_ node: TreeNode?, lower: Int?, upper: Int?) -> Bool {
        guard let node = node else { return true }
        if let lower = lower, node.value <= lower { return false }
        if let upper = upper, node.value >= upper { return false }
        return validate(node.left, lower: lower, upper: node.value)
            && validate(node.right, lower: node.value, upper: upper)
    }
    return validate(root, lower: nil, upper: nil)
}

// MARK: - In-order traversal (helper for testing)

public func inOrderValues(_ root: TreeNode?) -> [Int] {
    var result: [Int] = []
    func walk(_ node: TreeNode?) {
        guard let node = node else { return }
        walk(node.left)
        result.append(node.value)
        walk(node.right)
    }
    walk(root)
    return result
}

// MARK: - Generic tree debug printer

public protocol DebugTreeNode {
    var debugLabel: String { get }
    var children: [Self] { get }
}

public func debugTree<T: DebugTreeNode>(_ root: T, indent: Int = 0) -> String {
    let pad = String(repeating: "  ", count: indent)
    var output = "\(pad)\(root.debugLabel)\n"
    for child in root.children {
        output += debugTree(child, indent: indent + 1)
    }
    return output
}
