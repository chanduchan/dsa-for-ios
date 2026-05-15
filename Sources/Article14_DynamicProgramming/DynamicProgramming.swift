import Foundation

// MARK: - Problem 1: House Robber

public func rob(_ nums: [Int]) -> Int {
    var memo: [Int: Int] = [:]
    func best(_ i: Int) -> Int {
        if i < 0 { return 0 }
        if let cached = memo[i] { return cached }
        let result = Swift.max(best(i - 1), best(i - 2) + nums[i])
        memo[i] = result
        return result
    }
    return best(nums.count - 1)
}

public func robBottomUp(_ nums: [Int]) -> Int {
    guard !nums.isEmpty else { return 0 }
    if nums.count == 1 { return nums[0] }
    var dp = [Int](repeating: 0, count: nums.count)
    dp[0] = nums[0]
    dp[1] = Swift.max(nums[0], nums[1])
    for i in 2..<nums.count {
        dp[i] = Swift.max(dp[i - 1], dp[i - 2] + nums[i])
    }
    return dp.last!
}

public func robOptimal(_ nums: [Int]) -> Int {
    var prev = 0
    var curr = 0
    for n in nums {
        let next = Swift.max(curr, prev + n)
        prev = curr
        curr = next
    }
    return curr
}

// MARK: - Problem 2: Coin Change

public func coinChange(_ coins: [Int], _ amount: Int) -> Int {
    guard amount > 0 else { return 0 }
    let sentinel = amount + 1
    var dp = [Int](repeating: sentinel, count: amount + 1)
    dp[0] = 0

    for value in 1...amount {
        for coin in coins where coin <= value {
            dp[value] = Swift.min(dp[value], dp[value - coin] + 1)
        }
    }
    return dp[amount] == sentinel ? -1 : dp[amount]
}

// MARK: - Problem 3: Masonry layout (greedy)

public struct MasonryFrame: Equatable {
    public let x: Double
    public let y: Double
    public let width: Double
    public let height: Double

    public init(x: Double, y: Double, width: Double, height: Double) {
        self.x = x
        self.y = y
        self.width = width
        self.height = height
    }
}

public struct MasonryLayout {
    public let columnCount: Int
    public let columnWidth: Double
    public let spacing: Double

    public init(columnCount: Int, columnWidth: Double, spacing: Double) {
        precondition(columnCount > 0)
        self.columnCount = columnCount
        self.columnWidth = columnWidth
        self.spacing = spacing
    }

    public func compute(imageHeights: [Double]) -> [MasonryFrame] {
        var columnYs = [Double](repeating: 0, count: columnCount)
        var frames: [MasonryFrame] = []
        frames.reserveCapacity(imageHeights.count)

        for height in imageHeights {
            var shortest = 0
            for i in 1..<columnCount where columnYs[i] < columnYs[shortest] {
                shortest = i
            }
            let x = Double(shortest) * (columnWidth + spacing)
            let y = columnYs[shortest]
            frames.append(MasonryFrame(
                x: x, y: y, width: columnWidth, height: height
            ))
            columnYs[shortest] += height + spacing
        }
        return frames
    }

    public func totalHeight(for imageHeights: [Double]) -> Double {
        let frames = compute(imageHeights: imageHeights)
        return frames.map { $0.y + $0.height }.max() ?? 0
    }
}
