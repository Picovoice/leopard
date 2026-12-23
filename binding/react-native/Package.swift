// swift-tools-version: 5.7
import PackageDescription

let package = Package(
    name: "LeopardReactNative",
    platforms: [.iOS(.v13)],
    products: [
        .library(
            name: "LeopardReactNative",
            targets: ["LeopardReactNative"]
        )
    ],
    targets: [
        .target(
            name: "LeopardReactNative",
            dependencies: [
                .product(name: "ReactHeaders", package: "ReactNative"),
                .product(name: "ReactNativeHeaders", package: "ReactNative"),
                .product(name: "ReactNativeDependenciesHeaders", package: "ReactNative")
            ],
            path: "ios",
            sources: ["Leopard.swift"]
        ),
    ],
    swiftLanguageVersions: [.v5],
    cxxLanguageStandard: .cxx17
)
