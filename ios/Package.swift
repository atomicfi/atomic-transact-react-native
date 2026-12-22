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

// Exclude the Xcode project and the bridging header used only by CocoaPods.
let notSources = [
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
        .binaryTarget(
            name: "AtomicTransact",
            url: "https://github.com/atomicfi/atomic-transact-ios/releases/download/3.39.0/AtomicTransact.xcframework.zip",
            checksum: "97dc31260c55c590d30208ce305ff51ba238301cd1eb909ebe05e539d40072ca"
        ),
        .binaryTarget(
            name: "MuppetIOS",
            url: "https://github.com/atomicfi/atomic-transact-ios/releases/download/3.39.0/MuppetIOS.xcframework.zip",
            checksum: "30c38a0748de1897096d8ab435b750fac710b2a9f4ced64c2c02198fd7096c59"
        ),
        .binaryTarget(
            name: "Uplink",
            url: "https://github.com/atomicfi/atomic-transact-ios/releases/download/3.39.0/Uplink.xcframework.zip",
            checksum: "15bfc0fdc95a6b7b7eea53fc8dc8704c3c369cc9e4b2f8f870d08640c0a2c246"
        ),
    ],
    swiftLanguageModes: [.v5]
)
