import XCTest
@testable import Article05_Stacks

final class StacksTests: XCTestCase {

    func test_isValidParentheses_basic() {
        XCTAssertTrue(isValidParentheses("()"))
        XCTAssertTrue(isValidParentheses("()[]{}"))
        XCTAssertTrue(isValidParentheses("({[]})"))
        XCTAssertFalse(isValidParentheses("(]"))
        XCTAssertFalse(isValidParentheses("([)]"))
        XCTAssertFalse(isValidParentheses(")"))
        XCTAssertTrue(isValidParentheses(""))
    }

    func test_minStack_pushPopMin() {
        let stack = MinStack()
        stack.push(-2)
        stack.push(0)
        stack.push(-3)
        XCTAssertEqual(stack.getMin(), -3)
        stack.pop()
        XCTAssertEqual(stack.top(), 0)
        XCTAssertEqual(stack.getMin(), -2)
    }

    func test_minStack_empty() {
        let stack = MinStack()
        XCTAssertNil(stack.top())
        XCTAssertNil(stack.getMin())
        XCTAssertNil(stack.pop())
        XCTAssertTrue(stack.isEmpty)
    }

    func test_undoableHistory_undoRedo() {
        struct Doc { var title: String = "" }
        let history = UndoableHistory(initialState: Doc())
        let setTitle = UndoableAction<Doc>(
            label: "set",
            apply: { $0.title = "Hello" },
            reverse: { $0.title = "" }
        )

        history.perform(setTitle)
        XCTAssertEqual(history.current.title, "Hello")

        history.undo()
        XCTAssertEqual(history.current.title, "")

        history.redo()
        XCTAssertEqual(history.current.title, "Hello")
    }

    func test_undoableHistory_newActionClearsRedo() {
        struct Counter { var value = 0 }
        let history = UndoableHistory(initialState: Counter())
        let inc = UndoableAction<Counter>(
            label: "inc",
            apply: { $0.value += 1 },
            reverse: { $0.value -= 1 }
        )
        history.perform(inc)
        history.perform(inc)
        history.undo()
        XCTAssertTrue(history.canRedo)
        history.perform(inc)
        XCTAssertFalse(history.canRedo, "Performing a new action should clear redo")
    }
}
