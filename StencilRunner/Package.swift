// swift-tools-version: 6.0
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "StencilRunner",
    platforms: [
        .macOS(.v12)
    ],
    products: [
        .executable(name: "stencilRunner", targets: ["StencilRunner"])
    ],
    dependencies: [
        .package(url: "https://github.com/stencilproject/Stencil.git", from: "0.13.0"),
        .package(url: "https://github.com/jakeheis/SwiftCLI", from: "6.0.3"),
        .package(url: "https://github.com/onevcat/Rainbow.git", from: "4.0.0"),
        .package(url: "https://github.com/SwiftGen/StencilSwiftKit.git", from: "2.7.2"),
        .package(url: "https://github.com/Flight-School/AnyCodable", from: "0.6.0")

    ],
    targets: [
        .executableTarget(
            name: "StencilRunner",
            dependencies: [
                "Stencil",
                "SwiftCLI",
                "Rainbow",
                "StencilSwiftKit",
                "AnyCodable"
            ]
        ),
    ]
)
