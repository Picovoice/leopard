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
        .package(path: "../../../../../../../../")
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
