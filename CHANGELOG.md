# Changelog

What each release of the Auxia iOS SDK changes for an app, newest first.

## [0.1.0] - 2026-12-29

- No changes for iOS. This version keeps the iOS and Android SDKs on the same version number.

## [0.0.2] - 2026-12-23

- Updated the bundled DOMPurify to 3.5.0.

## [0.0.1] - 2026-12-15

The first release: a prebuilt `Auxia.xcframework` for iOS 16 and later, for apps built with Xcode
26.0 or later.

- `Auxia.start(_:)` with an `AuxiaConfiguration`, once at launch. Then `Auxia.setUserId(_:)` on login
  and logout, and `Auxia.setScreen(_:)` each time a screen is entered.
- Slots: `AuxiaSlot` in SwiftUI and `AuxiaSlotView` in UIKit, each with an optional `minHeight`.
  `AuxiaSlotView` says when it has something to show through `contentUpdateHandler` and `hasContent`.
- Overlays, presented over the screen in front with no code of your own.
  `Auxia.setBottomObstruction(_:)` keeps them above your own bottom bars.
- `Auxia.setContextualAttributes(_:scope:)`: values such as a tier or a cart value, sent each time
  the SDK asks for content, for the session or for the current screen.
- Scroll-triggered campaigns. A slot finds its screen's scroll view itself. Elsewhere, use
  `.auxiaScrollSource()` in SwiftUI or `Auxia.reportScrollOffset(_:)`.
- Views, clicks and dismissals are kept on the device until the server has them, and sent again when
  the app returns, the network comes back, or a while later, for up to 23 hours. They wait in an
  `io.auxia.sdk` folder in your app's Application Support, excluded from backup.
- A privacy manifest, which Xcode adds to your app's privacy report: the user ID, product interactions,
  and other data (your contextual attributes and the device's preferred language), all linked to the
  user and none used for tracking. No API that Apple requires a reason for. "Privacy" in the README
  says what to declare in App Store Connect.
