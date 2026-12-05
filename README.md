# Reclaim InApp SDK

[![Documentation](https://img.shields.io/badge/read_the-docs-blue)](https://docs.reclaimprotocol.org/inapp-sdks/ios)
[![Platforms](https://img.shields.io/endpoint?url=https%3A%2F%2Fswiftpackageindex.com%2Fapi%2Fpackages%2Freclaimprotocol%2Freclaim-inapp-ios-sdk%2Fbadge%3Ftype%3Dplatforms)](https://swiftpackageindex.com/reclaimprotocol/reclaim-inapp-ios-sdk)
[![Swift 6.0](https://img.shields.io/endpoint?url=https%3A%2F%2Fswiftpackageindex.com%2Fapi%2Fpackages%2Freclaimprotocol%2Freclaim-inapp-ios-sdk%2Fbadge%3Ftype%3Dswift-versions)](https://swiftpackageindex.com/reclaimprotocol/reclaim-inapp-ios-sdk)
[![Swift Package Manager](https://img.shields.io/badge/Swift_Package_Manager-compatible-green)](https://swiftpackageindex.com/reclaimprotocol/reclaim-inapp-ios-sdk)

This SDK allows you to integrate Reclaim's in-app verification process into your SwiftUI application.

## Prerequisites

- An iOS application source code (Support for iOS 13 or later).
- An iOS device running iOS 13 or later.
- A backend that creates verification sessions with your organization secret
  (`RECLAIM_ORG_SECRET`) from [Reclaim Builder](https://build.reclaimprotocol.org).
  The secret stays on your backend; the app never needs it.
- The ID of the provider to verify.

## Example

- See the [Reclaim Example - SwiftUI](Examples/SwiftUIExample/README.md) for a complete example of how to use the SDK in a SwiftUI application.
<!-- Under development -->
<!-- - See the [Reclaim Example - UIKit](Examples/StoryboardExample/README.md) for a complete example of how to use the SDK. -->

## Installation

### 1. Adding Reclaim InApp SDK to your Xcode Project

#### Method 1: When working with an Xcode project (Recommended):

Copy the following URL and use it to add Swift Package Manager (SPM) dependency into the Xcode project:

```
https://github.com/reclaimprotocol/reclaim-inapp-ios-sdk.git
```

##### How to add a Swift Package Manager (SPM) dependency to your Xcode project:

1. In your Xcode Editor's toolbar, click on `File` > `Add Package Dependency...`.
<img src="https://github.com/reclaimprotocol/reclaim-inapp-ios-sdk/raw/53a19f88c8d90df485a60dc20190f740cd9fd108/Screenshots/Install/1.png" width="500" alt="Add a dependency to your Xcode project">
2. In the `Add Package Dependency` dialog box, paste the URL `https://github.com/reclaimprotocol/reclaim-inapp-ios-sdk.git` into the `Search or Enter package URL` field on the top right corner of dialog box.
<img src="https://github.com/reclaimprotocol/reclaim-inapp-ios-sdk/raw/53a19f88c8d90df485a60dc20190f740cd9fd108/Screenshots/Install/2.png" width="500" alt="Add a dependency to your Xcode project">
3. Click `Add Package`.
4. In the other window, select your **app target** in the `Add to Targets` section and then click `Add package`.
<img src="https://github.com/reclaimprotocol/reclaim-inapp-ios-sdk/raw/53a19f88c8d90df485a60dc20190f740cd9fd108/Screenshots/Install/3.png" width="500" alt="Add a dependency to your Xcode project">

This should complete the installation of the Reclaim InApp SDK. Now follow the [steps below to link the necessary frameworks to your Xcode project](#2-add-reclaims-xcframeworks-to-your-xcode-project).

###### Note

- It's worth noting that you should commit the **swiftpm** folder that will be built and more specifically that the **Package.resolved** file should be included in your source control/git.

#### CocoaPods

The SDK is distributed only with Swift Package Manager. CocoaPods trunk is
read-only, so the `ReclaimInAppSdk` pod no longer receives updates. If your app
uses CocoaPods, remove any `pod 'ReclaimInAppSdk'` line from your `Podfile`, run
`pod install`, and then add the SDK with Swift Package Manager as described in
Method 1. Your app can use CocoaPods for other dependencies at the same time.

#### Method 2: When working with a Swift Package Manager manifest:

Either select a package version:

```
.package(url: "https://github.com/reclaimprotocol/reclaim-inapp-ios-sdk.git", from: "0.46.1")
```

Or select the main branch:

```
.package(url: "https://github.com/reclaimprotocol/reclaim-inapp-ios-sdk.git", branch: "main")
```

##### Select a product:

- ReclaimInAppSdk

```
.product(name: "ReclaimInAppSdk", package: "reclaim-inapp-ios-sdk")
```

<!-- ### 2. Add Reclaim's XCFrameworks to your Xcode Project

Run the following script to download Reclaim's XCFrameworks in your Xcode Project directory (The parent directory where your `.xcodeproj` is located).

```bash
bash <(curl -s https://raw.githubusercontent.com/reclaimprotocol/reclaim-inapp-ios-sdk/refs/heads/main/Scripts/download_frameworks.sh)
```

#### Link all frameworks

To link the necessary frameworks, follow this procedure.

<img src="https://github.com/reclaimprotocol/reclaim-inapp-ios-sdk/raw/53a19f88c8d90df485a60dc20190f740cd9fd108/Screenshots/Install/4.png" alt="Expand the Link Binary With Libraries build phase in Xcode" width="500">

1. Choose the frameworks to link.
    1. In the **Project Navigator**, click on your project target.
    2. Click the **Build Phases** tab.
    3. Expand **Link Binary With Libraries**.
    4. Click **+** (plus sign).
    5. Click **Add Other...** then **Add Files...**.
    6. From the **Choose frameworks and libraries to add**: dialog box, navigate to the `ReclaimXCFrameworks` directory in your Xcode Project directory's root and **select all the frameworks**.
    7. Command-click the frameworks in that directory then click Open.

<img src="https://github.com/reclaimprotocol/reclaim-inapp-ios-sdk/raw/53a19f88c8d90df485a60dc20190f740cd9fd108/Screenshots/Install/5.png" alt="Choose frameworks to link from the Choose frameworks and libraries to add: dialog box in Xcode" width="500">

2. Update search paths.
    1. Again, in the **Project Navigator**, click on your project target.
    2. Click the **Build Settings** tab.
    3. Double-click to the right of **Framework Search Paths**.
    4. In the combo box, click **+** (plus sign).
    5. Type `$(inherited)`. and press `Enter`.
    6. Click **+** (plus sign).
    7. Type `$(PROJECT_DIR)/ReclaimXCFrameworks/` and press `Enter`.

<img src="https://github.com/reclaimprotocol/reclaim-inapp-ios-sdk/raw/53a19f88c8d90df485a60dc20190f740cd9fd108/Screenshots/Install/6.png" alt="Update Framework Search Paths in Xcode" width="500">

After linking the frameworks, they should display in the **Frameworks, Libraries, and Embedded Content** section of your target's **General** settings.

3. Embed the dynamic frameworks

To embed your dynamic frameworks, complete the following procedure.

    1. In the **Project Navigator**, click on your project target.
    2. Click the **General** tab.
    3. Scroll down to the **Frameworks, Libraries, and Embedded Content** section.
    4. Click on each dynamic framework and set the **Embed** option to **Embed & Sign**.

<img src="https://github.com/reclaimprotocol/reclaim-inapp-ios-sdk/raw/53a19f88c8d90df485a60dc20190f740cd9fd108/Screenshots/Install/7.png" alt="Embed dynamic frameworks in Xcode" width="500">

    5. Don't include any static frameworks, including `PluginRegistrant.xcframework`. Do not embed them. Your embedded frameworks should only be dynamic frameworks and will look like the below screenshot.

<img src="https://github.com/reclaimprotocol/reclaim-inapp-ios-sdk/raw/53a19f88c8d90df485a60dc20190f740cd9fd108/Screenshots/Install/8.png" alt="Embed dynamic frameworks in Xcode" width="500">

    6. Click the **Build Phases** tab.
    7. Expand **Embed Frameworks**. Your dynamic frameworks should display in that section.

<img src="https://github.com/reclaimprotocol/reclaim-inapp-ios-sdk/raw/53a19f88c8d90df485a60dc20190f740cd9fd108/Screenshots/Install/9.png" alt="Embedded dynamic frameworks in Xcode" width="500"> -->

#### Build the project.

1. Open your app's project (`YourApp.xcodeproj`), or its workspace (`YourApp.xcworkspace`) if it has one, in Xcode.
2. Select **Product** > **Build** or press `Cmd + B`.

### 2. Updating iOS xcscheme

Your app performance will be severely impacted when you run debug executable on a physical device. Fixing this requires a simple change in your Xcode project xcscheme.

#### Method 1: Disable "Debug executable" (For Xcode 26 and above)

1. Open your project in Xcode.
2. Click on the project target.
3. Click on the **Scheme** dropdown.

<img src="https://github.com/reclaimprotocol/reclaim-inapp-ios-sdk/raw/53a19f88c8d90df485a60dc20190f740cd9fd108/Screenshots/Install/10.png" alt="Edit current xcscheme in Xcode" width="500">

4. Click on the **Edit Scheme** button.
5. Click on the **Run** tab.
6. Uncheck the **Debug executable** checkbox.

<img src="https://github.com/reclaimprotocol/reclaim-inapp-ios-sdk/raw/53a19f88c8d90df485a60dc20190f740cd9fd108/Screenshots/Install/11.png" alt="Enable Debug executable in Xcode" width="500">

#### Method 2: Update Environment Variables for XCScheme (For Xcode < 26) 
1. Open your project in Xcode.
2. Click on the project target.
3. Click on the **Scheme** dropdown.

<img src="https://github.com/reclaimprotocol/reclaim-inapp-ios-sdk/raw/53a19f88c8d90df485a60dc20190f740cd9fd108/Screenshots/Install/10.png" alt="Edit current xcscheme in Xcode" width="500">

4. Click on the **Edit Scheme** button.
5. Click on the **Run** tab.
6. Click on the **Arguments** tab and check the **Environment Variables** section.

<img src="https://github.com/reclaimprotocol/reclaim-inapp-ios-sdk/raw/53a19f88c8d90df485a60dc20190f740cd9fd108/Screenshots/Install/12.png" alt="Enable Debug executable in Xcode" width="500">

7. Add the following environment variable:
    - Key: `GODEBUG`
    - Value: `asyncpreemptoff=1`
8. Click on the **Close** button in the dialog and build the project.
9. Run the app on a physical device.

### 3. Start a verification

Your backend creates a verification session, and your app opens the session's
`verificationUrl`. The app needs no app ID, app secret, or configuration.

#### Create the session on your backend

Create one session per verification, with `verificationClientUrl` set to the
in-app SDK's client, `https://build.reclaimprotocol.org/share/inapp-sdk`. Keep
your organization secret (`RECLAIM_ORG_SECRET`) on the backend; never ship it
in the app.

With `curl`:

```bash
curl -X POST https://build.reclaimprotocol.org/verifications/sessions \
  -H "authorization: Bearer $RECLAIM_ORG_SECRET" \
  -H "content-type: application/json" \
  -d '{
    "providers": [{ "providerId": "<your-provider-id>" }],
    "context": { "userId": "abc" },
    "verificationClientUrl": "https://build.reclaimprotocol.org/share/inapp-sdk"
  }'
# → 201 { "id": "<sessionId>", "verificationUrl": "https://…?sessionId=<sessionId>&api=2", "status": "pending", … }
```

With the [`@reclaimprotocol/client`](https://www.npmjs.com/package/@reclaimprotocol/client)
package (Node.js):

```js
import { ReclaimVerification, VerificationClient } from '@reclaimprotocol/client'

const reclaim = ReclaimVerification.create({
  orgSecret: process.env.RECLAIM_ORG_SECRET,
})

const session = await reclaim.sessions.create({
  providers: [{ providerId: '<your-provider-id>' }],
  context: { userId: 'abc' },
  verificationClientUrl: VerificationClient.inAppSdk,
})
// Store session.id, then send session.verificationUrl (or session.id) to the app.
```

The session is bound to the Verification Client it was created for. If you
omit `verificationClientUrl`, Builder creates a Portal session, and the app's
requests fail with `403 x-reclaim-vc-id does not match this session`.

The verified result is delivered to your backend's callback subscription, not
returned by the app. Receive it with `reclaim.results.receive(...)` from the
same package.

#### Open it in the app

Pass the returned `verificationUrl` as a `.url` request:

```swift
do {
    let response = try await ReclaimVerification.startVerification(
        .url(verificationUrl)
    )
    // The claimant finished. Your backend receives the verified result.
} catch {
    print("Builder verification failed: \(error)")
}
```

Or, if your backend returns the session id instead of a link, pass it with
`api` set to `"2"` as a `.json` request:

```swift
let response = try await ReclaimVerification.startVerification(
    .json(["api": "2", "sessionId": sessionId])
)
```

- `sessionId` is the `id` from the session-creation response.
- Add `"diag": "1"` only if the session's `verificationUrl` contains `diag=1`.
- Only `api`, `sessionId`, and `diag` are read; other keys are ignored. The
  Builder URL comes from the SDK's configuration, never from the link or JSON.
- A Builder link or JSON without a `sessionId`, or a Builder request that
  fails, throws a `ReclaimVerificationError`. It never falls back to the legacy
  flow.

#### Handle errors

`ReclaimVerification.startVerification` can throw an error. The error can be one of the following:

- `ReclaimVerificationError.cancelled`: The verification was cancelled by the user.
- `ReclaimVerificationError.dismissed`: The verification was dismissed by the sdk.
- `ReclaimVerificationError.failed(let error)`: The verification failed due to an error.
- `ReclaimVerificationError.sessionExpired`: The verification session expired.

You can handle the error by using a `do-catch` block. For example:

```swift
do {
    let result = try await ReclaimVerification.startVerification(.url(verificationUrl))
} catch ReclaimVerificationError.cancelled {
    print("Verification cancelled")
} catch ReclaimVerificationError.dismissed {
    print("Verification dismissed")
}
```

#### Optional: another Builder deployment or Verification Client

To use another Builder deployment or a Verification Client registered for your
app, configure it once before opening a Builder link:

```swift
do {
    try await ReclaimVerification.setBuilderModeOverrides(
        ReclaimOverrides.BuilderMode(
            baseUrl: "https://build.reclaimprotocol.org",
            verificationClientId: "01234567-89ab-4def-8123-456789abcdef"
        )
    )
} catch {
    print("Builder config failed: \(error)")
}
```

`ReclaimVerification.clearAllOverrides()` restores the defaults.

## Legacy: App ID and App Secret

Apps that integrated before Builder start verifications with an App ID and App
Secret from [Reclaim Devtools](https://dev.reclaimprotocol.org/). This flow
ships the App Secret inside the app. Use Builder for new integrations.

The steps are:

1. Import the ReclaimInAppSdk module into your Swift file.

```swift
import ReclaimInAppSdk
```

2. Create a request object.

```swift
let request = ReclaimVerification.Request.params(
    try .init(
        /// You can use the appId and secret from Reclaim Devtools to create a request.
        /// Providing appId and secret here in this initializer is optional. 
        /// If you don't provide it, the SDK will use the appId and secret from the Info.plist file.
        // appId: "YOUR_APP_ID_FROM_RECLAIM_DEVTOOLS",
        // secret: "YOUR_APP_SECRET_FROM_RECLAIM_DEVTOOLS",
        /// This is the provider id that you've added to your app in Reclaim Devtools.
        /// The verification flow will use the provider information fetch by this provider id.
        providerId: providerId
    )
)
```

More ways to create a request object are available in the `ReclaimVerification.Request.*` apis.

3. Start the verification flow.

```swift
// This is the function that starts the verification flow.
// This may fail if device screen is getting shared.
let result = try await ReclaimVerification.startVerification(request)
```

The returned result is a `ReclaimVerification.Response` object. This object contains a response that has proofs, exception, and the sessionId if the verification is successful.

If the verification is cancelled or failed, the result will contain an exception.

You can use the `ReclaimVerification.Response` object to get the proof, exception, and sessionId.

```swift
let proof = result.response.proofs
let exception = result.response.exception
let sessionId = result.response.sessionId
```

If the verification is successful, the proof will contain the data that you need to store in your database.

If the verification is cancelled or failed, the exception will contain the error details.

## Overrides | Advanced Usage

You can use the `ReclaimOverrides` to customize the verification flow with `ReclaimVerification.setOverrides`.

The app info, provider, and session overrides apply only to the legacy flow:
Builder sessions use Builder's branding and provider configuration. Feature and
log overrides apply to both.

```swift
func setOverrides() {
    Task { @MainActor in
        do {
            try await ReclaimVerification.setOverrides(
                appInfo: ReclaimOverrides.ReclaimAppInfo(
                    appName: "Overriden Example",
                    appImageUrl: "https://placehold.co/400x400/png"
                )
                // Add other overrides here
            )
        } catch {
            print("unexpected failure error details: \(error)")
            showAlert(message: "Could not set overrides")
        }
    }
}
```

## Upgrading

To upgrade to a new version of the Reclaim InApp SDK, follow these steps:

1. Make sure you have the latest version of the Reclaim InApp SDK. Currently the latest version is `0.46.1`. 
1. Incase of any problems: remove package, clear build, restart Xcode, and add package again.

Migration guides will be available when a new version with API changes is released. 
