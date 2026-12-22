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
            .exact("15.20.1")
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
            url: "https://github.com/tradplus/TradPlusAdSDK-SPM-StartApp/releases/download/15.20.1/TPStartAppAdapter-15.20.1.xcframework.zip",
            checksum: "d617433302bfa8f311f99bb1d17d8d07093c40a6a2c1f8d6b0e1439ffdb127cd"
        ),
    ]
)
