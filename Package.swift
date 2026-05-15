// swift-tools-version: 5.9
// The companion repo for the "DSA for iOS Developers" Medium series.

import PackageDescription

let articles: [(num: String, name: String)] = [
    ("01", "Arrays"),
    ("02", "Hashing"),
    ("03", "TwoPointers"),
    ("04", "SlidingWindow"),
    ("05", "Stacks"),
    ("06", "Queues"),
    ("07", "LinkedLists"),
    ("08", "Recursion"),
    ("09", "Trees"),
    ("10", "BFSDFS"),
    ("11", "Heaps"),
    ("12", "BinarySearch"),
    ("13", "Tries"),
    ("14", "DynamicProgramming"),
    ("15", "Graphs"),
    ("16", "Backtracking"),
    ("17", "LRUCache"),
    ("18", "CombineOperator"),
]

let libraryTargets: [Target] = articles.map { article in
    .target(
        name: "Article\(article.num)_\(article.name)",
        path: "Sources/Article\(article.num)_\(article.name)"
    )
}

let testTargets: [Target] = articles.map { article in
    .testTarget(
        name: "Article\(article.num)_\(article.name)Tests",
        dependencies: [.target(name: "Article\(article.num)_\(article.name)")],
        path: "Tests/Article\(article.num)_\(article.name)Tests"
    )
}

let package = Package(
    name: "DSAForIOS",
    platforms: [
        .iOS(.v15),
        .macOS(.v12),
    ],
    products: articles.map { article in
        .library(
            name: "Article\(article.num)_\(article.name)",
            targets: ["Article\(article.num)_\(article.name)"]
        )
    },
    targets: libraryTargets + testTargets
)
