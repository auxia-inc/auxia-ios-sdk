// swift-tools-version: 6.2
// The Auxia iOS SDK 0.0.2, as a prebuilt Auxia.xcframework. See README.md.
import PackageDescription

let package = Package(
    name: "Auxia",
    platforms: [.iOS(.v16)],
    products: [.library(name: "Auxia", targets: ["Auxia"])],
    targets: [
        .binaryTarget(
            name: "Auxia",
            url: "https://github.com/auxia-inc/auxia-ios-sdk/releases/download/0.0.2/Auxia.xcframework.zip",
            checksum: "e6d614c0686f8501dec5f229a0d9da7d7bdcdec2d70782c6ea1ddb84bc57645e"
        ),
    ]
)
