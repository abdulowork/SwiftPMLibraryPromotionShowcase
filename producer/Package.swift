// swift-tools-version: 6.1

import PackageDescription

let package = Package(
    name: "producer",
    products: [
        .library(
            name: "producer",
            targets: ["producer"]),
    ],
    targets: [
        .target(
            name: "producer"
        ),
    ]
)
