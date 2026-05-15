import Foundation

// MARK: - Problem 1: Two Sum

public func twoSumNaive(_ nums: [Int], _ target: Int) -> [Int] {
    for i in 0..<nums.count {
        for j in (i + 1)..<nums.count where nums[i] + nums[j] == target {
            return [i, j]
        }
    }
    return []
}

public func twoSum(_ nums: [Int], _ target: Int) -> [Int] {
    var seen: [Int: Int] = [:]
    for (index, value) in nums.enumerated() {
        let complement = target - value
        if let matchIndex = seen[complement] {
            return [matchIndex, index]
        }
        seen[value] = index
    }
    return []
}

// MARK: - Problem 2: Group Anagrams

public func groupAnagrams(_ strs: [String]) -> [[String]] {
    var groups: [String: [String]] = [:]
    for word in strs {
        let key = String(word.sorted())
        groups[key, default: []].append(word)
    }
    return Array(groups.values)
}

// MARK: - Problem 3: Layout cache

public struct LayoutKey: Hashable {
    public let text: String
    public let fontName: String
    public let fontSize: Double
    public let availableWidth: Double

    public init(text: String, fontName: String, fontSize: Double, availableWidth: Double) {
        self.text = text
        self.fontName = fontName
        self.fontSize = fontSize
        self.availableWidth = availableWidth
    }
}

/// A simple memory-only layout cache keyed by `LayoutKey`.
public final class LayoutCache {
    private var storage: [LayoutKey: Double] = [:]
    private let limit: Int

    public init(limit: Int = 500) {
        self.limit = limit
    }

    public func height(for key: LayoutKey, compute: () -> Double) -> Double {
        if let cached = storage[key] { return cached }
        let computed = compute()
        if storage.count >= limit {
            storage.removeValue(forKey: storage.keys.first!)
        }
        storage[key] = computed
        return computed
    }

    public var count: Int { storage.count }
}

// MARK: - The CartItem gotcha (correct version)

public struct CartItem: Hashable {
    public let id: UUID
    public let name: String
    public var quantity: Int

    public init(id: UUID = UUID(), name: String, quantity: Int) {
        self.id = id
        self.name = name
        self.quantity = quantity
    }

    public static func == (lhs: CartItem, rhs: CartItem) -> Bool {
        lhs.id == rhs.id
    }

    public func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
}
