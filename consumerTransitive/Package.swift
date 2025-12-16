// swift-tools-version: 6.1

import PackageDescription

let package = Package(
    name: "consumerTransitive",
    products: [
        .library(
            name: "consumerTransitive",
            type: .dynamic,
            targets: ["consumerTransitive"]),
    ],
    dependencies: [
        .package(path: "../consumerDirect"),
        .package(path: "../producer"),
    ],
    targets: [
        .target(
            name: "consumerTransitive",
            dependencies: [
                .product(name: "consumerDirect", package: "consumerDirect"),
                .product(name: "producer", package: "producer"),
            ]
        ),
    ]
)
