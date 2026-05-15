import Foundation

// MARK: - Problem 1: Fibonacci, three ways

public func fibNaive(_ n: Int) -> Int {
    if n < 2 { return n }
    return fibNaive(n - 1) + fibNaive(n - 2)
}

public func fib(_ n: Int) -> Int {
    var memo: [Int: Int] = [:]
    func helper(_ k: Int) -> Int {
        if k < 2 { return k }
        if let cached = memo[k] { return cached }
        let result = helper(k - 1) + helper(k - 2)
        memo[k] = result
        return result
    }
    return helper(n)
}

public func fibIterative(_ n: Int) -> Int {
    if n < 2 { return n }
    var (a, b) = (0, 1)
    for _ in 2...n {
        (a, b) = (b, a + b)
    }
    return b
}

// MARK: - Problem 2: Unique Paths

public func uniquePathsNaive(_ m: Int, _ n: Int) -> Int {
    func paths(_ r: Int, _ c: Int) -> Int {
        if r == m - 1 || c == n - 1 { return 1 }
        return paths(r + 1, c) + paths(r, c + 1)
    }
    return paths(0, 0)
}

public func uniquePaths(_ m: Int, _ n: Int) -> Int {
    var memo = Array(
        repeating: Array(repeating: 0, count: n),
        count: m
    )
    func paths(_ r: Int, _ c: Int) -> Int {
        if r == m - 1 || c == n - 1 { return 1 }
        if memo[r][c] != 0 { return memo[r][c] }
        let result = paths(r + 1, c) + paths(r, c + 1)
        memo[r][c] = result
        return result
    }
    return paths(0, 0)
}
