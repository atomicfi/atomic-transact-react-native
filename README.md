# @atomicfi/transact-react-native

React Native bridge for the Transact SDK

See our [documentation](https://docs.atomicfi.com/reference/transact-sdk#libraries__react-native) for additional information.

## Installation

### Expo

Expo is the recommended way to create a new React Native app. The SDK supports Expo SDK 54 or later.

The SDK contains native iOS and Android code, so it can't run in Expo Go. Run your app in a [development build](https://docs.expo.dev/develop/development-builds/introduction/) instead. Install the SDK and `expo-dev-client`:

```bash
npx expo install @atomicfi/transact-react-native expo-dev-client
```

The SDK doesn't need a config plugin. Expo autolinking adds it to the iOS and Android projects when they're generated. Build and run the app:

```bash
npx expo run:ios
```

```bash
npx expo run:android
```

To build in the cloud instead, use [EAS Build](https://docs.expo.dev/develop/development-builds/create-a-build/) with a development profile:

```bash
eas build --profile development --platform all
```

Rebuild your development build after you install or update the SDK. A build made without it throws "The package '@atomicfi/transact-react-native' doesn't seem to be linked" when you call `Atomic.transact`.

### React Native CLI

```bash
yarn add @atomicfi/transact-react-native
```

On iOS, install the CocoaPods dependencies:

```bash
(cd ios && pod install)
```

On Android, autolinking sets everything up when you build.

### Requirements

- **iOS:** Xcode 16.4 or greater, iOS 15.0 or greater
- **Android:** Compile SDK 36 or greater, Kotlin 2.1 or greater, Android Gradle Plugin 8.9.1 or greater

Apps on Expo SDK 54 or later, or React Native 0.81 or later, meet these by default.

## Contributing

Atomic's SDK team maintains this SDK and makes all changes to its code. To report a bug, ask a question or request a feature, open a [GitHub issue](https://github.com/atomicfi/atomic-transact-react-native/issues/new); for a bug, also tell your Atomic account manager. See [CONTRIBUTING.md](CONTRIBUTING.md) for what to include, and [AGENTS.md](AGENTS.md) if you use an AI coding agent.
