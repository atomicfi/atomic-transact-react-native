// swift-tools-version: 6.0
import PackageDescription

// Swift Package Manager support for React Native's SwiftPM autolinking
// (react-native >= 0.87). CocoaPods users are unaffected; see the podspec.
//
// The autolinker builds this manifest through a symlink at
// <app>/build/generated/autolinking/libs/TransactReactNative, so the React
// Native package path below resolves relative to that symlink, not to this
// directory.
//
// SwiftPM cannot compile Swift and Objective-C in one target, so the module is
// split in two. The Swift target holds the implementation. The Objective-C
// target registers that Swift class with React Native (RCT_EXTERN_MODULE) and
// only needs it at link time, so the dependency runs one way.
let reactHeaders: [Target.Dependency] = [
    .product(name: "ReactHeaders", package: "ReactNative"),
    .product(name: "ReactNativeHeaders", package: "ReactNative"),
    .product(name: "ReactNativeDependenciesHeaders", package: "ReactNative"),
]

// Both source targets live in this directory. Keep SwiftPM from scanning the
// vendored frameworks (their PrivacyInfo.xcprivacy files would be picked up as
// duplicate resources), the CocoaPods-era Xcode project, and the bridging
// header, which only CocoaPods uses.
let notSources = [
    "frameworks",
    "TransactReactNative.xcodeproj",
    "TransactReactNative-Bridging-Header.h",
]

let package = Package(
    name: "TransactReactNative",
    platforms: [.iOS(.v15)],
    products: [
        .library(name: "TransactReactNative", targets: ["TransactReactNative"]),
    ],
    dependencies: [
        .package(name: "ReactNative", path: "../../../../xcframeworks"),
    ],
    targets: [
        .target(
            name: "TransactReactNative",
            dependencies: ["TransactReactNativeSwift"] + reactHeaders,
            path: ".",
            exclude: notSources,
            sources: ["TransactReactNative.m"],
            // No public headers. SwiftPM still needs a valid directory here.
            publicHeadersPath: "."
        ),
        .target(
            name: "TransactReactNativeSwift",
            dependencies: ["AtomicTransact", "MuppetIOS", "Uplink"] + reactHeaders,
            path: ".",
            exclude: notSources,
            sources: ["TransactReactNative.swift"]
        ),
        .binaryTarget(name: "AtomicTransact", path: "frameworks/AtomicTransact.xcframework"),
        .binaryTarget(name: "MuppetIOS", path: "frameworks/MuppetIOS.xcframework"),
        .binaryTarget(name: "Uplink", path: "frameworks/Uplink.xcframework"),
    ],
    swiftLanguageModes: [.v5]
)
