import Foundation

// MARK: - Problem 1: Maximum Average Subarray I

public func findMaxAverageNaive(_ nums: [Int], _ k: Int) -> Double {
    var best = -Double.infinity
    for i in 0...(nums.count - k) {
        let sum = nums[i..<(i + k)].reduce(0, +)
        best = max(best, Double(sum) / Double(k))
    }
    return best
}

public func findMaxAverage(_ nums: [Int], _ k: Int) -> Double {
    precondition(k > 0 && k <= nums.count)
    var windowSum = nums[0..<k].reduce(0, +)
    var best = windowSum

    for right in k..<nums.count {
        windowSum += nums[right]
        windowSum -= nums[right - k]
        best = max(best, windowSum)
    }

    return Double(best) / Double(k)
}

// MARK: - Problem 2: Longest Substring Without Repeating Characters

public func lengthOfLongestSubstring(_ s: String) -> Int {
    let chars = Array(s)
    var seen = Set<Character>()
    var left = 0
    var best = 0

    for right in 0..<chars.count {
        while seen.contains(chars[right]) {
            seen.remove(chars[left])
            left += 1
        }
        seen.insert(chars[right])
        best = max(best, right - left + 1)
    }
    return best
}

// MARK: - Problem 3: Sliding-time-window rate limiter

public final class RateLimiter {
    private let limit: Int
    private let window: TimeInterval
    private var timestamps: [Date] = []
    private let queue = DispatchQueue(label: "RateLimiter")

    public init(limit: Int, per window: TimeInterval) {
        self.limit = limit
        self.window = window
    }

    @discardableResult
    public func tryAcquire(now: Date = Date()) -> Bool {
        queue.sync {
            let cutoff = now.addingTimeInterval(-window)

            while let first = timestamps.first, first < cutoff {
                timestamps.removeFirst()
            }

            guard timestamps.count < limit else { return false }
            timestamps.append(now)
            return true
        }
    }

    public var currentCount: Int {
        queue.sync { timestamps.count }
    }
}
