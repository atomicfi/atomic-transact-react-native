## [RELEASE_DATE (YYYY-MM-DD)]

### Impact

- [IMPACT_DESCRIPTION_1]
- [IMPACT_DESCRIPTION_2]

### Changes

- [CHANGE_DESCRIPTION_1]
- [CHANGE_DESCRIPTION_2]
- [CHANGE_DESCRIPTION_3]

### Platform SDK Versions

- Android [[ANDROID_SDK_VERSION]](https://github.com/atomicfi/atomic-transact-android-public/releases/tag/v[ANDROID_SDK_VERSION])
- iOS [[IOS_SDK_VERSION]](https://github.com/atomicfi/atomic-transact-ios/releases/tag/[IOS_SDK_VERSION])

**Full Changelog**: https://github.com/atomicfi/atomic-transact-react-native/compare/[PREVIOUS_VERSION]...[VERSION]

---

## Template Usage Instructions

When creating a new release, replace the following placeholders:

- `[RELEASE_DATE]` - Release date in YYYY-MM-DD format
- `[IMPACT_DESCRIPTION_X]` - Description of the impact of the release on users or systems
- `[CHANGE_DESCRIPTION_X]` - Description of changes, features, or fixes
- `[ANDROID_SDK_VERSION]` - Version of the Android SDK (check android/build.gradle)
- `[IOS_SDK_VERSION]` - Version of the iOS SDK (check atomicfi_transact_react_native.podspec)
- `[PREVIOUS_VERSION]` - Previous version for changelog comparison

### Finding Platform SDK Versions

- **Android SDK Version**: Check `transact_version` in `android/build.gradle`
- **iOS SDK Version**: Check the `AtomicTransact` exact version in `atomicfi_transact_react_native.podspec` against the release URLs in `ios/Package.swift`.
