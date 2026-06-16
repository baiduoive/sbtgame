// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "SBTSignalBridgeKit",
    platforms: [
        .iOS(.v16),
        .macOS(.v10_15)
    ],
    products: [
        .library(
            name: "SBTSignalBridgeKit",
            targets: ["SBTSignalBridgeKit"]
        )
    ],
    targets: [
        .target(
            name: "SBTSignalBridgeKit",
            path: "Sources/SBTSignalBridgeKit"
        )
    ]
)
