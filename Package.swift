// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "PacerrCore",
    platforms: [.iOS(.v17), .macOS(.v13)],
    products: [.library(name: "PacerrCore", targets: ["PacerrCore"])],
    targets: [
        .target(name: "PacerrCore", path: "Shared"),
        .testTarget(name: "PacerrCoreTests", dependencies: ["PacerrCore"], path: "PacerrTests"),
    ]
)
