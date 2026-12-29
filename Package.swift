// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "BunloopInApp",
    platforms: [.iOS(.v16), .macOS(.v13)],
    products: [.library(name: "BunloopInApp", targets: ["BunloopInApp"])],
    targets: [.target(name: "BunloopInApp")]
)
