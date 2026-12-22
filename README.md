# @atomicfi/transact-react-native

React Native bridge for the Transact SDK

See our [documentation](https://docs.atomicfi.com/reference/transact-sdk#libraries__react-native) for additional information.

## Installation and upgrades

This package requires React Native 0.75.0 or later. Install `@atomicfi/transact-react-native` as usual. The JavaScript API is unchanged.

- **CocoaPods and Expo** — Keep your existing autolinking and `react_native_post_install` setup. Run `pod install` in your iOS project or rebuild your Expo development client as usual. Xcode resolves the native SDK through Swift Package Manager automatically. No Atomic-specific Podfile changes are needed for autolinked apps.
- **Manual CocoaPods integrations** — Replace the pod name `atomicfi-transact-react-native` with `atomicfi_transact_react_native` and update any explicit podspec paths to `atomicfi_transact_react_native.podspec`. Keep the same npm package path. Your Podfile must load React Native’s `react_native_pods.rb` and call `react_native_post_install` in its `post_install` block so Xcode links the Swift package.
- **React Native SwiftPM apps** — With React Native 0.87 or later, rerun your usual SwiftPM autolinking step. SwiftPM downloads the same native SDK version as the CocoaPods integration.

New releases use static iOS frameworks. If your app requires the previous dynamic variant, pin `@atomicfi/transact-react-native@3.16.1-dynamic`, the last dynamic release.

## Contributing

Atomic's SDK team maintains this SDK and makes all changes to its code. To report a bug, ask a question or request a feature, open a [GitHub issue](https://github.com/atomicfi/atomic-transact-react-native/issues/new); for a bug, also tell your Atomic account manager. See [CONTRIBUTING.md](CONTRIBUTING.md) for what to include, and [AGENTS.md](AGENTS.md) if you use an AI coding agent.
