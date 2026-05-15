import Foundation

// MARK: - Problem 1: Half-open binary search

public func binarySearch(_ nums: [Int], _ target: Int) -> Int {
    var low = 0
    var high = nums.count
    while low < high {
        let mid = low + (high - low) / 2
        if nums[mid] == target { return mid }
        else if nums[mid] < target { low = mid + 1 }
        else { high = mid }
    }
    return -1
}

/// First index `i` such that `nums[i] >= target` (or `nums.count` if none).
public func lowerBound(_ nums: [Int], _ target: Int) -> Int {
    var low = 0
    var high = nums.count
    while low < high {
        let mid = low + (high - low) / 2
        if nums[mid] < target { low = mid + 1 } else { high = mid }
    }
    return low
}

/// First index `i` such that `nums[i] > target` (or `nums.count` if none).
public func upperBound(_ nums: [Int], _ target: Int) -> Int {
    var low = 0
    var high = nums.count
    while low < high {
        let mid = low + (high - low) / 2
        if nums[mid] <= target { low = mid + 1 } else { high = mid }
    }
    return low
}

// MARK: - Problem 2: Search in Rotated Sorted Array

public func searchRotated(_ nums: [Int], _ target: Int) -> Int {
    var low = 0
    var high = nums.count
    while low < high {
        let mid = low + (high - low) / 2
        if nums[mid] == target { return mid }

        if nums[low] <= nums[mid] {
            if nums[low] <= target && target < nums[mid] {
                high = mid
            } else {
                low = mid + 1
            }
        } else {
            if nums[mid] < target && target <= nums[high - 1] {
                low = mid + 1
            } else {
                high = mid
            }
        }
    }
    return -1
}

// MARK: - Problem 3: Cumulative-height layout

public struct CumulativeLayout {
    public let cumulativeHeights: [Double]
    public let cellHeights: [Double]
    public var totalHeight: Double { cumulativeHeights.last ?? 0 }

    public init(cellHeights: [Double]) {
        self.cellHeights = cellHeights
        var running: Double = 0
        var cumulative: [Double] = [0]
        cumulative.reserveCapacity(cellHeights.count + 1)
        for h in cellHeights {
            running += h
            cumulative.append(running)
        }
        self.cumulativeHeights = cumulative
    }

    public func indexAtOffset(_ y: Double) -> Int? {
        guard !cellHeights.isEmpty, y >= 0, y < totalHeight else { return nil }
        var low = 0
        var high = cumulativeHeights.count - 1
        while low < high {
            let mid = low + (high - low) / 2
            if cumulativeHeights[mid] <= y {
                low = mid + 1
            } else {
                high = mid
            }
        }
        return low - 1
    }
}
