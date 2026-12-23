// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "Jolt",
    platforms: [.iOS(.v17), .macOS(.v14)],
    products: [.library(name: "JoltSwiftUI", targets: ["JoltSwiftUI"])],
    targets: [
        .target(name: "JoltGraphExecutor", path: "Sources/JoltGraphExecutor"),
        .target(name: "JoltCircleKernel", path: "Sources/JoltCircleKernel"),
        .target(name: "JoltCore", dependencies: ["JoltGraphExecutor", "JoltCircleKernel"], path: "Sources/JoltCore"),
        .target(name: "JoltSwiftUI", dependencies: ["JoltCore"], path: "Sources/JoltSwiftUI", resources: [.process("Shaders")]),
        .testTarget(name: "JoltSwiftUITests", dependencies: ["JoltSwiftUI"], path: "Tests/JoltSwiftUITests"),
        .testTarget(name: "JoltCoreTests", dependencies: ["JoltCore"], path: "Tests/JoltCoreTests", resources: [.process("Fixtures")])
    ]
)
