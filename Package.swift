// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "TinmeyStaticIgnite",
    platforms: [.macOS(.v14)],
    dependencies: [
//        .package(name: "Ignite", path: "../../../Libraries/Ignite")
        .package(url: "https://github.com/twostraws/Ignite.git", branch: "main")
    ],
    targets: [
        .executableTarget(
            name: "TinmeyStaticIgnite",
            dependencies: ["Ignite"]),
    ]
)
