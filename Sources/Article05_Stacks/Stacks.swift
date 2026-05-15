import Foundation

// MARK: - Problem 1: Valid Parentheses

public func isValidParentheses(_ s: String) -> Bool {
    let pairs: [Character: Character] = [")": "(", "]": "[", "}": "{"]
    var stack: [Character] = []

    for char in s {
        if let expectedOpener = pairs[char] {
            guard stack.popLast() == expectedOpener else { return false }
        } else {
            stack.append(char)
        }
    }
    return stack.isEmpty
}

// MARK: - Problem 2: Min Stack

public final class MinStack {
    private var values: [Int] = []
    private var mins: [Int] = []

    public init() {}

    public func push(_ x: Int) {
        values.append(x)
        mins.append(Swift.min(x, mins.last ?? x))
    }

    @discardableResult
    public func pop() -> Int? {
        _ = mins.popLast()
        return values.popLast()
    }

    public func top() -> Int? {
        values.last
    }

    public func getMin() -> Int? {
        mins.last
    }

    public var isEmpty: Bool { values.isEmpty }
    public var count: Int { values.count }
}

// MARK: - Problem 3: Undoable history

public struct UndoableAction<State> {
    public let label: String
    public let apply: (inout State) -> Void
    public let reverse: (inout State) -> Void

    public init(
        label: String,
        apply: @escaping (inout State) -> Void,
        reverse: @escaping (inout State) -> Void
    ) {
        self.label = label
        self.apply = apply
        self.reverse = reverse
    }
}

public final class UndoableHistory<State> {
    private var state: State
    private var undoStack: [UndoableAction<State>] = []
    private var redoStack: [UndoableAction<State>] = []

    public init(initialState: State) {
        self.state = initialState
    }

    public var current: State { state }
    public var canUndo: Bool { !undoStack.isEmpty }
    public var canRedo: Bool { !redoStack.isEmpty }

    public func perform(_ action: UndoableAction<State>) {
        action.apply(&state)
        undoStack.append(action)
        redoStack.removeAll()
    }

    public func undo() {
        guard let action = undoStack.popLast() else { return }
        action.reverse(&state)
        redoStack.append(action)
    }

    public func redo() {
        guard let action = redoStack.popLast() else { return }
        action.apply(&state)
        undoStack.append(action)
    }
}
