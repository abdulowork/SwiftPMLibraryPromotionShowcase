// swift-tools-version: 6.1

import PackageDescription

let package = Package(
    name: "executable",
    dependencies: [
        .package(path: "consumerTransitive"),
        .package(path: "consumerDirect"),
        .package(path: "producer")
    ],
    targets: [
        .executableTarget(
            name: "executable",
            dependencies: [
                .product(name: "consumerDirect", package: "consumerDirect"),
                .product(name: "consumerTransitive", package: "consumerTransitive"),
                .product(name: "producer", package: "producer"),
            ]
        ),
    ]
)
