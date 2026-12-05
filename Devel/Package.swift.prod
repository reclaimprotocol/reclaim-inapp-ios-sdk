// swift-tools-version: 5.8
// The swift-tools-version declares the minimum version of Swift required to build this package.

// GENERATED FILE, DO NOT EDIT BY HAND

import PackageDescription

let sdkTargets = getSdkTargets()
let sdkTargetNames = sdkTargets.map { $0.name }

let package = Package(
    name: "ReclaimInAppSdk",
    defaultLocalization: "en",
    platforms: [
        .iOS(.v13),
        .macOS(.v10_15)
    ],
    products: [
        // Products define the executables and libraries a package produces, making them visible to other packages.
        .library(
            name: "ReclaimInAppSdk",
            targets: [
                "ReclaimInAppSdk"
            ] + sdkTargetNames
        )
    ],
    targets: [
        // Targets are the basic building blocks of a package, defining a module or a test suite.
        // Targets can depend on other targets in this package and products from dependencies.
        .target(
            name: "ReclaimInAppSdk",
            resources: [
                .process("Resources")
            ]
        ),
        .testTarget(
            name: "ReclaimInAppSdkTests",
            dependencies: ["ReclaimInAppSdk"]
        )
    ] + sdkTargets
)

func getSdkTargets() -> [Target] {
    return [
        .binaryTarget(
            name: "App",
            url: "https://reclaim-inapp-sdk.s3.ap-south-1.amazonaws.com/ios/0.46.1/BinaryTargets/App.zip",
            checksum: "50cf2cfbcf91813fba1e9eb69d3a39f2c3ba9b4495558ddcdf1dbb6493f5d5ca"
        ),
        .binaryTarget(
            name: "cupertino_http",
            url: "https://reclaim-inapp-sdk.s3.ap-south-1.amazonaws.com/ios/0.46.1/BinaryTargets/cupertino_http.zip",
            checksum: "dbafa7efc634f4b6691e15a3b4a3a85bc595bbaaa776a9268726407946087c1d"
        ),
        .binaryTarget(
            name: "Flutter",
            url: "https://reclaim-inapp-sdk.s3.ap-south-1.amazonaws.com/ios/0.46.1/BinaryTargets/Flutter.zip",
            checksum: "ecca571eae271e8ef12355e7d2d44289fad53238b6a3cba4cf02b238c825c8f8"
        ),
        .binaryTarget(
            name: "FlutterPluginRegistrant",
            url: "https://reclaim-inapp-sdk.s3.ap-south-1.amazonaws.com/ios/0.46.1/BinaryTargets/FlutterPluginRegistrant.zip",
            checksum: "36c2b0b09955dd67c3348ffe29ff7ebea2f92a8b363a3eda0cfc37192b18960b"
        ),
        .binaryTarget(
            name: "objective_c",
            url: "https://reclaim-inapp-sdk.s3.ap-south-1.amazonaws.com/ios/0.46.1/BinaryTargets/objective_c.zip",
            checksum: "7de6fd6010ed13a43fe11f203140540a350b93929d8fd37bd5c0a1f8f4307fa7"
        ),
        .binaryTarget(
            name: "reclaim",
            url: "https://reclaim-inapp-sdk.s3.ap-south-1.amazonaws.com/ios/0.46.1/BinaryTargets/reclaim.zip",
            checksum: "a71e78fae75b76521d33cfe6c44247f29201f40986e0f91183d13fb0b6d2104a"
        ),
    ]
}

