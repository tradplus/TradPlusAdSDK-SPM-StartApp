// swift-tools-version:5.3

import PackageDescription

let package = Package(
    name: "TradPlusStartAppAdapter",
    platforms: [
        .iOS(.v12),
    ],
    products: [
        .library(
            name: "TradPlusStartAppAdapter",
            targets: ["TradPlusStartAppAdapter"]
        ),
    ],
    dependencies: [
        .package(
            url: "https://github.com/tradplus/TradPlusAdSDK-SPM.git",
            .upToNextMinor(from: "15.21.0")
        ),
        .package(
            url: "https://github.com/StartApp-SDK/StartAppSDK-SwiftPackage.git",
            .exact("4.15.0")
        ),
    ],
    targets: [
        .target(
            name: "TradPlusStartAppAdapter",
            dependencies: [
                .target(name: "TPStartAppAdapter"),
                .product(name: "TradPlusAdSDK", package: "TradPlusAdSDK-SPM"),
                .product(name: "StartApp", package: "StartAppSDK-SwiftPackage"),
            ],
            path: ".",
            sources: ["Sources/TradPlusStartAppAdapter/TradPlusStartAppAdapter.swift"]
        ),
        .binaryTarget(
            name: "TPStartAppAdapter",
            url: "https://github.com/tradplus/TradPlusAdSDK-SPM-StartApp/releases/download/15.21.0/TPStartAppAdapter-15.21.0.xcframework.zip",
            checksum: "8bd7bf63d8fb42a55015910677a54ce11fca1f0e7cab1ad0f1ebdf29d28225f1"
        ),
    ]
)
