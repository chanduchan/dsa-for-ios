import Foundation

// MARK: - Problem 1: Valid Palindrome

public func isPalindromeNaive(_ s: String) -> Bool {
    let cleaned = s.lowercased().filter { $0.isLetter || $0.isNumber }
    return cleaned == String(cleaned.reversed())
}

public func isPalindrome(_ s: String) -> Bool {
    let chars = Array(s)
    var left = 0
    var right = chars.count - 1

    while left < right {
        while left < right && !chars[left].isLetter && !chars[left].isNumber {
            left += 1
        }
        while left < right && !chars[right].isLetter && !chars[right].isNumber {
            right -= 1
        }
        if chars[left].lowercased() != chars[right].lowercased() {
            return false
        }
        left += 1
        right -= 1
    }
    return true
}

// MARK: - Problem 2: Container With Most Water

public func maxArea(_ height: [Int]) -> Int {
    var left = 0
    var right = height.count - 1
    var best = 0

    while left < right {
        let area = min(height[left], height[right]) * (right - left)
        best = max(best, area)
        if height[left] < height[right] {
            left += 1
        } else {
            right -= 1
        }
    }
    return best
}

// MARK: - Problem 3: Chat-message merge

public struct ChatMessage: Equatable {
    public let id: UUID
    public let timestamp: Date
    public let body: String

    public init(id: UUID = UUID(), timestamp: Date, body: String) {
        self.id = id
        self.timestamp = timestamp
        self.body = body
    }
}

public func merge(local: [ChatMessage], remote: [ChatMessage]) -> [ChatMessage] {
    var result: [ChatMessage] = []
    result.reserveCapacity(local.count + remote.count)

    var i = 0
    var j = 0
    var seen = Set<UUID>()

    while i < local.count && j < remote.count {
        let l = local[i]
        let r = remote[j]

        if l.timestamp <= r.timestamp {
            if seen.insert(l.id).inserted { result.append(l) }
            i += 1
        } else {
            if seen.insert(r.id).inserted { result.append(r) }
            j += 1
        }
    }

    while i < local.count {
        if seen.insert(local[i].id).inserted { result.append(local[i]) }
        i += 1
    }
    while j < remote.count {
        if seen.insert(remote[j].id).inserted { result.append(remote[j]) }
        j += 1
    }

    return result
}
