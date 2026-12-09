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
            .exact("15.19.0")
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
            url: "https://github.com/tradplus/TradPlusAdSDK-SPM-StartApp/releases/download/15.19.0/TPStartAppAdapter-15.19.0.xcframework.zip",
            checksum: "e61fefd81b0d77e12c090413c2ce159f25a07e1317d947cb046be8e9e6db4220"
        ),
    ]
)
