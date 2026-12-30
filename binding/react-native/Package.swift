// swift-tools-version: 5.7
import PackageDescription

let package = Package(
    name: "LeopardReactNative",
    platforms: [.iOS(.v13)],
    products: [
        .library(
            name: "LeopardReactNative",
            targets: ["LeopardReactNative", "LeopardReactNativeBridge"]
        )
    ],
    dependencies: [
        .package(
            name: "Leopard-iOS"
            url: "https://github.com/Picovoice/leopard.git",
            .upToNextMinor(from: "3.1.0")
        ),
        .package(name: "ReactNative", path: "../../../../xcframeworks"),
        .package(name: "React-GeneratedCode", path: "../../../ios")
    ],
    targets: [
        .target(
            name: "LeopardReactNative",
            dependencies: [
                .product(name: "Leopard", package: "Leopard-iOS"),
                .product(name: "ReactHeaders", package: "ReactNative"),
                .product(name: "ReactNativeHeaders", package: "ReactNative"),
                .product(name: "ReactNativeDependenciesHeaders", package: "ReactNative")
            ],
            path: "ios",
            sources: ["Leopard.swift"]
        ),
        .target(
            name: "LeopardReactNativeBridge",
            dependencies: [
                .product(name: "ReactHeaders", package: "ReactNative"),
                .product(name: "ReactNativeHeaders", package: "ReactNative"),
                .product(name: "ReactNativeDependenciesHeaders", package: "ReactNative")
            ],
            path: "ios",
            sources: ["Leopard.m"],
            publicHeadersPath: "include",
            linkerSettings: [.unsafeFlags(["-ObjC"])]
        )
    ],
    swiftLanguageVersions: [.v5],
    cxxLanguageStandard: .cxx17
)
