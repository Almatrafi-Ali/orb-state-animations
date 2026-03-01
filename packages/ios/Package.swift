// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "OrbStateAnimations",
    platforms: [
        .iOS(.v15)
    ],
    products: [
        .library(
            name: "OrbStateAnimations",
            targets: ["OrbStateAnimations"]
        )
    ],
    targets: [
        .target(
            name: "OrbStateAnimations",
            path: "Sources"
        )
    ]
)
