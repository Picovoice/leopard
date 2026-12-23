// swift-tools-version:5.7
import PackageDescription
let package = Package(
    name: "Leopard_flutter",
    platforms: [
        .iOS(.v16)
    ],
    products: [
        .library(
            name: "leopard-flutter",
            targets: ["leopard_flutter"]
        )
    ],
    dependencies: [
        .package(url: "https://github.com/Picovoice/leopard.git", exact: "3.1.0")
    ],
    targets: [
        .target(
            name: "leopard_flutter",
            dependencies: [
                .product(name: "Leopard", package: "leopard")
            ],
            exclude: [
                "LeopardPlugin.h",
                "LeopardPlugin.m"
            ]
        )
    ]
)
