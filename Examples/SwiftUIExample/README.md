# Reclaim Example - SwiftUI

An example SwiftUI app that starts a Reclaim verification from a Builder
session URL. See [ContentView.swift](SwiftUIExample/ContentView.swift).

## Prerequisites

- A verification session created for the in-app SDK. Create it from your
  backend, or with `curl`, using your organization secret from
  [Reclaim Builder](https://build.reclaimprotocol.org). Set
  `verificationClientUrl` to
  `https://build.reclaimprotocol.org/share/inapp-sdk`; see the
  [SDK README](../../README.md).

## Run the example

1. Open `SwiftUIExample.xcodeproj` in Xcode.
2. Build and run it on a device or simulator.
3. Paste the session's `verificationUrl` and tap **Start Verification**.

The app needs no App ID or App Secret. Your backend receives the verified
result through its callback subscription.
