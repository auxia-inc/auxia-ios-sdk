// swift-tools-version: 6.2
// The Auxia iOS SDK 0.0.1, as a prebuilt Auxia.xcframework. See README.md.
import PackageDescription

let package = Package(
    name: "Auxia",
    platforms: [.iOS(.v16)],
    products: [.library(name: "Auxia", targets: ["Auxia"])],
    targets: [
        .binaryTarget(
            name: "Auxia",
            url: "https://github.com/auxia-inc/auxia-ios-sdk/releases/download/0.0.1/Auxia.xcframework.zip",
            checksum: "f7c8c3e8ad4f2988ad3cbff60567fe207841e16044e3e76b9e07c252c30ecad8"
        ),
    ]
)
