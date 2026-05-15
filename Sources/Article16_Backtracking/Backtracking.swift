import Foundation

// MARK: - Problem 1: Subsets

public func subsets(_ nums: [Int]) -> [[Int]] {
    var result: [[Int]] = []
    var current: [Int] = []

    func backtrack(_ index: Int) {
        if index == nums.count {
            result.append(current)
            return
        }
        backtrack(index + 1)

        current.append(nums[index])
        backtrack(index + 1)
        current.removeLast()
    }

    backtrack(0)
    return result
}

// MARK: - Problem 2: Permutations

public func permute(_ nums: [Int]) -> [[Int]] {
    var result: [[Int]] = []
    var current: [Int] = []
    var used = [Bool](repeating: false, count: nums.count)

    func backtrack() {
        if current.count == nums.count {
            result.append(current)
            return
        }
        for i in 0..<nums.count where !used[i] {
            used[i] = true
            current.append(nums[i])

            backtrack()

            current.removeLast()
            used[i] = false
        }
    }

    backtrack()
    return result
}

// MARK: - Problem 3: A/B test variant generator

public struct Feature: Hashable {
    public let name: String
    public let variants: [String]

    public init(name: String, variants: [String]) {
        self.name = name
        self.variants = variants
    }
}

public protocol VariantConstraint {
    /// Returns true if the partial assignment is still feasible.
    func isFeasible(_ assignment: [String: String]) -> Bool
}

public struct VariantGenerator {
    public let features: [Feature]
    public let constraints: [VariantConstraint]

    public init(features: [Feature], constraints: [VariantConstraint]) {
        self.features = features
        self.constraints = constraints
    }

    public func allCombinations() -> [[String: String]] {
        var result: [[String: String]] = []
        var current: [String: String] = [:]

        func backtrack(_ featureIndex: Int) {
            if featureIndex == features.count {
                result.append(current)
                return
            }
            let feature = features[featureIndex]
            for variant in feature.variants {
                current[feature.name] = variant

                if constraints.allSatisfy({ $0.isFeasible(current) }) {
                    backtrack(featureIndex + 1)
                }

                current.removeValue(forKey: feature.name)
            }
        }

        backtrack(0)
        return result
    }
}

/// `if ifFeature == isVariant, then thenFeature must be mustBeVariant`.
public struct RequiresConstraint: VariantConstraint {
    public let ifFeature: String
    public let isVariant: String
    public let thenFeature: String
    public let mustBeVariant: String

    public init(ifFeature: String, isVariant: String, thenFeature: String, mustBeVariant: String) {
        self.ifFeature = ifFeature
        self.isVariant = isVariant
        self.thenFeature = thenFeature
        self.mustBeVariant = mustBeVariant
    }

    public func isFeasible(_ assignment: [String: String]) -> Bool {
        guard assignment[ifFeature] == isVariant else { return true }
        guard let actual = assignment[thenFeature] else { return true }
        return actual == mustBeVariant
    }
}
