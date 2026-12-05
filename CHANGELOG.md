## 0.46.1

* Update protocol library with post quantum cryptography support.
* Update build.reclaimprotocol.org support.
* Fix the first verification after app start failing with `LateInitializationError`.
* Build the iOS frameworks with Swift Package Manager (`flutter build swift-package`) instead
  of CocoaPods, whose trunk is now read-only. Plugins now ship inside a single dynamic
  `FlutterPluginRegistrant.xcframework` instead of one xcframework per plugin.
* Stop publishing the iOS SDK to CocoaPods trunk. The iOS SDK is distributed with Swift Package
  Manager only.

## 0.45.0

* Updates inapp module dependency to 0.45.0

