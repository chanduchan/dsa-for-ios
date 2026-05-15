import Foundation

// MARK: - Generic tree node for BFS/DFS examples

public final class GenericTreeNode<T> {
    public var value: T
    public var children: [GenericTreeNode<T>]

    public init(_ value: T, children: [GenericTreeNode<T>] = []) {
        self.value = value
        self.children = children
    }
}

// MARK: - DFS (recursive and iterative)

public func dfs<T>(_ root: GenericTreeNode<T>?, visit: (T) -> Void) {
    guard let root = root else { return }
    visit(root.value)
    for child in root.children {
        dfs(child, visit: visit)
    }
}

public func dfsIterative<T>(_ root: GenericTreeNode<T>?, visit: (T) -> Void) {
    guard let root = root else { return }
    var stack: [GenericTreeNode<T>] = [root]
    while let node = stack.popLast() {
        visit(node.value)
        for child in node.children.reversed() {
            stack.append(child)
        }
    }
}

// MARK: - BFS

public func bfs<T>(_ root: GenericTreeNode<T>?, visit: (T) -> Void) {
    guard let root = root else { return }
    var queue: [GenericTreeNode<T>] = [root]
    var head = 0
    while head < queue.count {
        let node = queue[head]; head += 1
        visit(node.value)
        for child in node.children {
            queue.append(child)
        }
    }
}

// MARK: - Problem 2: Level-order traversal of binary tree

public final class BinaryNode {
    public var value: Int
    public var left: BinaryNode?
    public var right: BinaryNode?
    public init(_ value: Int, left: BinaryNode? = nil, right: BinaryNode? = nil) {
        self.value = value
        self.left = left
        self.right = right
    }
}

public func levelOrder(_ root: BinaryNode?) -> [[Int]] {
    guard let root = root else { return [] }
    var result: [[Int]] = []
    var queue: [BinaryNode] = [root]

    while !queue.isEmpty {
        let levelSize = queue.count
        var level: [Int] = []
        level.reserveCapacity(levelSize)

        for _ in 0..<levelSize {
            let node = queue.removeFirst()
            level.append(node.value)
            if let left = node.left { queue.append(left) }
            if let right = node.right { queue.append(right) }
        }
        result.append(level)
    }
    return result
}

// MARK: - Problem 3: Shortest deep-link path

public enum Screen: Hashable {
    case home
    case inbox
    case thread(id: String)
    case message(threadId: String, msgId: String)
    case settings
    case profile(userId: String)
}

public protocol ScreenGraph {
    func transitions(from screen: Screen) -> [Screen]
}

public func shortestPath(
    from start: Screen,
    to goal: Screen,
    in graph: ScreenGraph
) -> [Screen]? {
    if start == goal { return [start] }

    var queue: [(screen: Screen, path: [Screen])] = [(start, [start])]
    var head = 0
    var visited: Set<Screen> = [start]

    while head < queue.count {
        let (screen, path) = queue[head]; head += 1

        for next in graph.transitions(from: screen) {
            if visited.contains(next) { continue }
            visited.insert(next)

            let newPath = path + [next]
            if next == goal { return newPath }
            queue.append((next, newPath))
        }
    }

    return nil
}
