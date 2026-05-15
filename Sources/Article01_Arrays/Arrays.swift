import Foundation

// MARK: - Problem 1: Remove Duplicates from Sorted Array

/// Naive version using `remove(at:)` — O(n²).
/// Included to demonstrate the trap; not for production use.
public func removeDuplicatesNaive(_ nums: inout [Int]) -> Int {
    var i = 1
    while i < nums.count {
        if nums[i] == nums[i - 1] {
            nums.remove(at: i)
        } else {
            i += 1
        }
    }
    return nums.count
}

/// Write-pointer version — O(n) time, O(1) space.
public func removeDuplicates(_ nums: inout [Int]) -> Int {
    guard !nums.isEmpty else { return 0 }

    var writeIndex = 1
    for readIndex in 1..<nums.count {
        if nums[readIndex] != nums[readIndex - 1] {
            nums[writeIndex] = nums[readIndex]
            writeIndex += 1
        }
    }
    return writeIndex
}

// MARK: - Problem 2: Product of Array Except Self

/// Two-pass prefix/suffix accumulation. O(n) time, O(1) extra space.
public func productExceptSelf(_ nums: [Int]) -> [Int] {
    let n = nums.count
    var result = Array(repeating: 1, count: n)

    for i in 1..<n {
        result[i] = result[i - 1] * nums[i - 1]
    }

    var rightProduct = 1
    for i in stride(from: n - 1, through: 0, by: -1) {
        result[i] *= rightProduct
        rightProduct *= nums[i]
    }

    return result
}

// MARK: - Problem 3: Notification queue

public struct PushNotification: Equatable {
    public let id: UUID
    public let payload: Data

    public init(id: UUID = UUID(), payload: Data = Data()) {
        self.id = id
        self.payload = payload
    }
}

/// Naive — O(n²) because `removeFirst()` shifts on every call.
public func processQueueNaive(
    _ incoming: [PushNotification],
    handle: (PushNotification) -> Void
) {
    var queue = incoming
    while !queue.isEmpty {
        let next = queue.removeFirst()
        handle(next)
    }
}

/// Index-based — O(n).
public func processQueue(
    _ incoming: [PushNotification],
    handle: (PushNotification) -> Void
) {
    var index = 0
    while index < incoming.count {
        handle(incoming[index])
        index += 1
    }
}
