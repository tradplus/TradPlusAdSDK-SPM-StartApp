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
            .exact("15.20.0")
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
            url: "https://github.com/tradplus/TradPlusAdSDK-SPM-StartApp/releases/download/15.20.0/TPStartAppAdapter-15.20.0.xcframework.zip",
            checksum: "08b1b2d64977d5919ec1cd4fa67d81cf4d0f390a20a81de0ceaf32955444e2a6"
        ),
    ]
)
