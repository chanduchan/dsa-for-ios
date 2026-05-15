# DSA for iOS Developers — Companion Code

The reference implementation for every problem and pattern in the **[DSA for iOS Developers](https://medium.com/@yourusername/dsa-for-ios-developers-series-index)** Medium series.

Eighteen articles. Every algorithm. Every interview problem. Every production-grade iOS example. Each one as a real Swift module with XCTest cases you can run, modify, and benchmark.

---

## Quick start

```bash
git clone https://github.com/yourusername/dsa-for-ios.git
cd dsa-for-ios
open Package.swift          # opens in Xcode
```

In Xcode, hit **⌘U** to run all tests. Each article is its own module under `Sources/`; its tests live under `Tests/`.

Want to just experiment? Open any `.swift` file and run the tests for that module (⌃⌘U on the test class).

---

## The series

| # | Article | Module | Status |
|---|---------|--------|--------|
| 01 | Arrays — Why `removeFirst()` is slower than you think | `Article01_Arrays` | ✅ |
| 02 | Hashing — How `NSCache` and `Dictionary` actually work | `Article02_Hashing` | ✅ |
| 03 | Two Pointers — From merging chat messages to reversing strings | `Article03_TwoPointers` | ✅ |
| 04 | Sliding Window — The pattern behind Combine's `debounce` | `Article04_SlidingWindow` | ✅ |
| 05 | Stacks — `UINavigationController` is a data structure | `Article05_Stacks` | ✅ |
| 06 | Queues — `OperationQueue` and why FIFO isn't always enough | `Article06_Queues` | ✅ |
| 07 | Linked Lists — When Swift's `Array` isn't the right tool | `Article07_LinkedLists` | ✅ |
| 08 | Recursion & Memoization — Thinking in sub-problems | `Article08_Recursion` | ✅ |
| 09 | Trees — Traversing view hierarchies the algorithmic way | `Article09_Trees` | ✅ |
| 10 | BFS vs DFS — Choosing the right search | `Article10_BFSDFS` | ✅ |
| 11 | Heaps — Priority queues, `qualityOfService`, and top-K | `Article11_Heaps` | ✅ |
| 12 | Binary Search — Beyond sorted arrays | `Article12_BinarySearch` | ✅ |
| 13 | Tries — Building a fast contact-search autocomplete | `Article13_Tries` | ✅ |
| 14 | Dynamic Programming — Memoized layouts and view math | `Article14_DynamicProgramming` | ✅ |
| 15 | Graphs — Modeling deep links and screen-flow dependencies | `Article15_Graphs` | ✅ |
| 16 | Backtracking — Generating layouts and permutations | `Article16_Backtracking` | ✅ |
| 17 | Capstone — LRU image cache from scratch | `Article17_LRUCache` | ✅ |
| 18 | Capstone — Combine-style sliding window operator | `Article18_CombineOperator` | ✅ |

---

## Repository structure

```
dsa-for-ios/
├── Package.swift                 # Swift Package manifest, one library per article
├── Sources/
│   ├── Article01_Arrays/
│   │   └── Arrays.swift          # Solutions from the article
│   ├── Article02_Hashing/
│   │   └── Hashing.swift
│   └── ...                       # 18 total
└── Tests/
    ├── Article01_ArraysTests/
    │   └── ArraysTests.swift     # XCTest cases for every solution
    ├── Article02_HashingTests/
    │   └── HashingTests.swift
    └── ...
```

Every article module is **independent** — no cross-imports. You can read, run, and modify one article's code without understanding the others.

---

## Conventions

- **Public APIs** are everything you'd see in the article. Internal helpers are `private` or `fileprivate`.
- **Test names** mirror the section names in the article. "Problem 1 — Remove Duplicates" → `test_problem1_removeDuplicates_*`.
- **Big-O is documented** in code comments only when it's non-obvious or the lesson of the section.
- **No external dependencies.** Everything is Swift standard library, Foundation, or Combine (for Article 18).

---

## Platform requirements

- **iOS 15+** or **macOS 12+** — needed for `actor` (Articles 6, 8, 17) and full Combine support (Article 18).
- **Swift 5.9** or later.
- **Xcode 15** or later recommended.

The pure-algorithm code (most articles) runs on Linux and any Apple platform. UIKit-flavored examples in the articles (the view-tree debug printer, the masonry layout) are demonstrated in the prose but stripped from the test modules so the package builds cross-platform.

---

## Contributing

Spotted a bug or a better solution? PRs welcome. Please:

1. Keep test names descriptive.
2. Match the article's voice in comments (terse, focused on the *why*).
3. Don't add dependencies — keep each module standalone.

---

## License

MIT. See [LICENSE](./LICENSE).

---

*This repo accompanies the Medium series. If you find it useful, star it, share it with one colleague, and consider following the series on Medium.*
