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
            .exact("15.18.0")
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
            url: "https://github.com/tradplus/TradPlusAdSDK-SPM-StartApp/releases/download/15.18.0/TPStartAppAdapter-15.18.0.xcframework.zip",
            checksum: "98d534c651a80d24aab737d8cf84b9c301ea2df878dc4ac48687c130cf77deb1"
        ),
    ]
)
