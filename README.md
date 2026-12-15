# Auxia iOS SDK

The Auxia SDK for iOS apps, as a Swift package. It shows Auxia campaigns in your app: in slots you
place on your screens, and in overlays it presents over them.

Each commit here is one release. Pull requests and issues are turned off. For help, contact your
Auxia team.

## Requirements

| | |
| --- | --- |
| Xcode | 26.0 or later |
| iOS deployment target | 16 or later |

## Installing

In Xcode, choose **File > Add Package Dependencies…** and enter
`https://github.com/auxia-inc/auxia-ios-sdk`. Choose the dependency rule **Exact Version**, enter
`0.0.1`, and add the `Auxia` library to your app's target.

In a `Package.swift`:

```swift
dependencies: [
    .package(url: "https://github.com/auxia-inc/auxia-ios-sdk", exact: "0.0.1"),
],
// and in your target:
dependencies: [.product(name: "Auxia", package: "auxia-ios-sdk")],
```

Pin an exact version. Until 1.0, any release may change the API, and SwiftPM's usual rules
("Up to Next Major Version", `from:`) move to every later 0.x release. Read the
[changelog](CHANGELOG.md) before you change the pin.

## Starting

```swift
import Auxia

Auxia.start(AuxiaConfiguration(projectId: "<your project id>", apiKey: "<your API key>"))
Auxia.setUserId("<the signed-in user's id>")
Auxia.setScreen("home")
```

Then place slots: `AuxiaSlot(slotName: "home-feed")` in SwiftUI, or
`AuxiaSlotView(slotName: "home-feed")` in UIKit. Overlays need nothing more.

## A prebuilt framework

The package is `Auxia.xcframework`, prebuilt, not source. Two things follow:

- **A `switch` over `AuxiaAttributeScope` needs `@unknown default`**, since a later release may add a
  scope. Without it, a target in the Swift 6 language mode fails to compile, and one in Swift 5 mode
  gets a warning.
- **Crash reports need this release's debug symbols** to show the SDK's frames. Download
  `Auxia.dSYMs.zip` from the release on this repository's Releases page, and upload its dSYMs to your
  crash reporter.

## Privacy

The framework carries its own privacy manifest, which Xcode adds to your app's privacy report. It
declares, all linked to the user and none used for tracking:

- **User ID**: the ID you pass to `Auxia.setUserId(_:)`.
- **Product interaction**: which campaigns were shown, tapped or dismissed, and when.
- **Other data**: the values you pass to `Auxia.setContextualAttributes(_:scope:)`, and the device's
  preferred language.

Each is used for app functionality, product personalization and analytics; the other data for the
last two only. The SDK uses no API that Apple requires a reason for.

The manifest doesn't fill in your app's privacy details in App Store Connect: include these three
types there yourself. Xcode's privacy report lists them (in the Organizer, Control-click your app's
archive and choose Generate Privacy Report).

The SDK can only call your contextual attributes "other data". If you pass something Apple names, such
as a purchase amount or an email address, declare that type in your app's privacy details as well.

## License

The Auxia Mobile SDK License v1: https://docs.auxia.io/legal/mobile-sdk-license-v1. Only Auxia customers may use the SDK. See
[LICENSE](LICENSE). The framework includes open-source parts; their licenses are in
[THIRD_PARTY_NOTICES](THIRD_PARTY_NOTICES).
