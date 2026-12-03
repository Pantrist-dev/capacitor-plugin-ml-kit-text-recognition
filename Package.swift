// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "PantristCapacitorPluginMlKitTextRecognition",
    platforms: [.iOS(.v16)],
    products: [
        .library(
            name: "CapacitorPluginMlKitTextRecognitionPlugin",
            targets: ["CapacitorPluginMlKitTextRecognitionPlugin"])
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor.git", from: "9.0.0")
    ],
    targets: [
        .target(
            name: "CapacitorPluginMlKitTextRecognitionPlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor")
            ],
            path: "ios/Sources/CapacitorPluginMlKitTextRecognitionPlugin"),
        .testTarget(
            name: "CapacitorPluginMlKitTextRecognitionPluginTests",
            dependencies: ["CapacitorPluginMlKitTextRecognitionPlugin"],
            path: "ios/Tests/CapacitorPluginMlKitTextRecognitionPluginTests")
    ]
)
