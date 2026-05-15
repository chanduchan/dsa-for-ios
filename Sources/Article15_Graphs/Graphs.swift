import Foundation

// MARK: - Problem 1: Number of Islands

public func numIslands(_ grid: [[Character]]) -> Int {
    var grid = grid
    let m = grid.count
    guard m > 0 else { return 0 }
    let n = grid[0].count

    func dfs(_ r: Int, _ c: Int) {
        if r < 0 || r >= m || c < 0 || c >= n { return }
        if grid[r][c] != "1" { return }
        grid[r][c] = "#"
        dfs(r + 1, c)
        dfs(r - 1, c)
        dfs(r, c + 1)
        dfs(r, c - 1)
    }

    var count = 0
    for r in 0..<m {
        for c in 0..<n where grid[r][c] == "1" {
            dfs(r, c)
            count += 1
        }
    }
    return count
}

// MARK: - Problem 2: Course Schedule (Kahn's algorithm)

public func canFinish(_ numCourses: Int, _ prerequisites: [[Int]]) -> Bool {
    var graph = [[Int]](repeating: [], count: numCourses)
    var inDegree = [Int](repeating: 0, count: numCourses)

    for edge in prerequisites {
        let (after, before) = (edge[0], edge[1])
        graph[before].append(after)
        inDegree[after] += 1
    }

    var queue: [Int] = []
    for i in 0..<numCourses where inDegree[i] == 0 {
        queue.append(i)
    }

    var taken = 0
    var head = 0
    while head < queue.count {
        let course = queue[head]; head += 1
        taken += 1
        for next in graph[course] {
            inDegree[next] -= 1
            if inDegree[next] == 0 {
                queue.append(next)
            }
        }
    }

    return taken == numCourses
}

// MARK: - Problem 3: Weighted shortest path (Dijkstra)

public struct WeightedTransition {
    public let to: String
    public let cost: Double

    public init(to: String, cost: Double) {
        self.to = to
        self.cost = cost
    }
}

public protocol WeightedGraph {
    func transitions(from node: String) -> [WeightedTransition]
}

public func shortestWeightedPath(
    from start: String,
    to goal: String,
    in graph: WeightedGraph
) -> (cost: Double, path: [String])? {

    struct Entry: Comparable {
        let cost: Double
        let node: String
        let path: [String]
        static func < (lhs: Entry, rhs: Entry) -> Bool { lhs.cost < rhs.cost }
        static func == (lhs: Entry, rhs: Entry) -> Bool { lhs.cost == rhs.cost }
    }

    var bestCost: [String: Double] = [start: 0]

    // Simple priority queue using a sorted array — fine for small graphs.
    // For larger graphs, use a proper heap (Article 11).
    var queue: [Entry] = [Entry(cost: 0, node: start, path: [start])]

    while !queue.isEmpty {
        queue.sort { $0.cost < $1.cost }
        let entry = queue.removeFirst()

        if entry.node == goal {
            return (entry.cost, entry.path)
        }
        if let known = bestCost[entry.node], entry.cost > known { continue }

        for t in graph.transitions(from: entry.node) {
            let newCost = entry.cost + t.cost
            if newCost < (bestCost[t.to] ?? .infinity) {
                bestCost[t.to] = newCost
                queue.append(Entry(
                    cost: newCost,
                    node: t.to,
                    path: entry.path + [t.to]
                ))
            }
        }
    }

    return nil
}
