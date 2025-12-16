// swift-tools-version: 6.1

import PackageDescription

let package = Package(
    name: "consumerDirect",
    products: [
        .library(
            name: "consumerDirect",
            type: .dynamic,
            targets: ["consumerDirect"]),
    ],
    dependencies: [
        .package(path: "../producer"),
    ],
    targets: [
        .target(
            name: "consumerDirect",
            dependencies: [
                .product(name: "producer", package: "producer"),
            ]
        ),
    ]
)
