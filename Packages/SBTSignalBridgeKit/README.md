# SBTSignalBridgeKit

Reusable SwiftUI package for server-driven WebView launches with:

- camera upload support for web file inputs
- photo library upload support
- files picker fallback
- WebKit media capture permission handling for trusted hosts
- reactive language forwarding through `@AppStorage("settings.language")`
- audio keepalive workarounds for game-like web runtimes

Requires `iOS 16+`.

## Add To An App

```swift
dependencies: [
    .package(path: "../SBTSignalBridgeKit")
]
```

```swift
import SBTSignalBridgeKit
```

## Configure

```swift
let webConfiguration = SBTSignalBridgeConfig(
    serverDomain: "jacksfun.live",
    webToken: "5c160e8b1481f0a927e849d794cd7921c560f623ab40af689bc42d8ad7466dc6",
    bundleID: "com.sbt.gamereader"
)
```

Preset example:

```swift
SBTSignalBridgeConfig.readerSignalPreset
```

## Launch Panel

```swift
SBTSignalLaunchPanel(
    configuration: .readerSignalPreset
)
```

## Root Flow

```swift
SBTSignalLaunchGate(
    configuration: .readerSignalPreset,
    requestReviewBeforeCheck: false
) {
    SBTReaderShellView()
}
```

## Required Info.plist Keys

- `NSCameraUsageDescription`
- `NSMicrophoneUsageDescription`
- `NSPhotoLibraryUsageDescription`
