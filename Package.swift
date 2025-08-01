// swift-tools-version:5.6

import PackageDescription

let package = Package(
    name: "ScreenplayKit",
    platforms: [
        .iOS(.v14)
    ],
    products: [
        .library(
            name: "ScreenplayKit",
            targets: ["ScreenplayKit"]),
    ],
    dependencies: [],
    targets: [
        .target(
            name: "ScreenplayKit",
            dependencies: []),
    ]
)
