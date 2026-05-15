import XCTest
@testable import Article16_Backtracking

final class BacktrackingTests: XCTestCase {

    func test_subsets_powerSetSize() {
        XCTAssertEqual(subsets([1, 2, 3]).count, 8)
        XCTAssertEqual(subsets([]).count, 1)
        XCTAssertEqual(subsets([1, 2, 3, 4]).count, 16)
    }

    func test_subsets_containsKnownElements() {
        let result = subsets([1, 2, 3]).map { $0.sorted() }
        XCTAssertTrue(result.contains([]))
        XCTAssertTrue(result.contains([1, 2, 3]))
        XCTAssertTrue(result.contains([1, 3]))
        XCTAssertTrue(result.contains([2]))
    }

    func test_permute_count() {
        XCTAssertEqual(permute([1, 2, 3]).count, 6)
        XCTAssertEqual(permute([1]).count, 1)
        XCTAssertEqual(permute([]).count, 1) // single empty permutation
    }

    func test_permute_allUnique() {
        let perms = permute([1, 2, 3, 4])
        XCTAssertEqual(Set(perms.map { $0 }).count, 24)
    }

    func test_variantGenerator_unconstrained() {
        let features = [
            Feature(name: "F1", variants: ["A", "B"]),
            Feature(name: "F2", variants: ["X", "Y"])
        ]
        let gen = VariantGenerator(features: features, constraints: [])
        XCTAssertEqual(gen.allCombinations().count, 4)
    }

    func test_variantGenerator_withRequiresConstraint() {
        let features = [
            Feature(name: "F1", variants: ["A", "B"]),
            Feature(name: "F2", variants: ["X", "Y"])
        ]
        // If F1 = A then F2 must = X. So (A, Y) is forbidden.
        let constraint = RequiresConstraint(
            ifFeature: "F1", isVariant: "A",
            thenFeature: "F2", mustBeVariant: "X"
        )
        let gen = VariantGenerator(features: features, constraints: [constraint])
        let combos = gen.allCombinations()
        XCTAssertEqual(combos.count, 3)  // (A,X), (B,X), (B,Y) — not (A,Y)

        // Verify (A, Y) is absent.
        let forbiddenPresent = combos.contains { $0["F1"] == "A" && $0["F2"] == "Y" }
        XCTAssertFalse(forbiddenPresent)
    }
}
