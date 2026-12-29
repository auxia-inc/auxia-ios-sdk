// swift-tools-version: 6.2
// The Auxia iOS SDK 0.1.0, as a prebuilt Auxia.xcframework. See README.md.
import PackageDescription

let package = Package(
    name: "Auxia",
    platforms: [.iOS(.v16)],
    products: [.library(name: "Auxia", targets: ["Auxia"])],
    targets: [
        .binaryTarget(
            name: "Auxia",
            url: "https://github.com/auxia-inc/auxia-ios-sdk/releases/download/0.1.0/Auxia.xcframework.zip",
            checksum: "406a2bf8429a2286402d157e66b3f11e97f013db5d4f76b1e54368cd8d52f6bb"
        ),
    ]
)
