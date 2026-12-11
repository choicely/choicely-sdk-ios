// swift-tools-version: 5.5
import PackageDescription

let package = Package(
    name: "Choicely",
    // A version string, not `.v17`: `.v17` needs swift-tools-version 5.9 and this manifest declares 5.5.
    platforms: [.iOS("17.0")],
    products: [
        .library(name: "ChoicelyCore", targets: ["Choicely"]),
        .library(name: "ChoicelyMap", targets: ["ChoicelyMap"]),
        .library(name: "ChoicelyFirebase", targets: ["ChoicelyFirebaseSDK"]),
        .library(name: "ChoicelyShop", targets: ["ChoicelyShop"]),
        .library(name: "ChoicelyAd", targets: ["ChoicelyAdSDK"]),
        .library(name: "ChoicelyReactNative", targets: ["ChoicelyReactNative", "ChoicelyReactNativeEngine", "hermesvm", "rnllama", "libavcodec", "libavformat", "libavutil", "libswresample"]),
    ],
    dependencies: [
        .package(url: "https://github.com/layoutBox/FlexLayout.git", .upToNextMajor(from: "2.0.10")),
        .package(url: "https://github.com/Cocoanetics/DTCoreText.git", .upToNextMajor(from: "1.6.28")),
        .package(url: "https://github.com/firebase/firebase-ios-sdk.git", .upToNextMajor(from: "11.10.0")),
        .package(url: "https://github.com/firebase/FirebaseUI-iOS.git", .upToNextMajor(from: "14.0.0")),
        .package(url: "https://github.com/googleads/swift-package-manager-google-mobile-ads.git", .upToNextMajor(from: "12.0.0")),
        // ChoicelyCore's module interface imports RealmSwift (library evolution
        // exposes internal imports), so consumers must be able to resolve it.
        .package(url: "https://github.com/realm/realm-swift.git", .upToNextMajor(from: "20.0.0"))
    ],
    targets: [
        .target(
            name: "Choicely",
            dependencies: [
                "ChoicelyCore", "FlexLayout", "DTCoreText",
                .product(name: "RealmSwift", package: "realm-swift")
            ]
        ),
        .target(
            name: "ChoicelyFirebaseSDK",
            dependencies: [
                "ChoicelyFirebase",
                .product(name: "FirebaseAnalytics", package: "firebase-ios-sdk"),
                .product(name: "FirebaseFacebookAuthUI", package: "FirebaseUI-iOS")
            ]
        ),
        .target(
            name: "ChoicelyAdSDK",
            dependencies: [
                "ChoicelyAd",
                .product(name: "GoogleMobileAds", package: "swift-package-manager-google-mobile-ads")
            ]
        ),
        .binaryTarget(
            name: "ChoicelyCore",
            url: "https://github.com/choicely/choicely-sdk-ios/releases/download/2.4.0/ChoicelyCore.xcframework.zip",
            checksum: "ce5117c8cc5a97b80abb6b921bf6d19c883db1d9fa406d81faf48cbf21022cb5"
        ),
        .binaryTarget(
            name: "ChoicelyMap",
            url: "https://github.com/choicely/choicely-sdk-ios/releases/download/2.4.0/ChoicelyMap.xcframework.zip",
            checksum: "0254aa463c5f82d40d53bed25de6fe128fe9b5ed7a747ab1c98fe6e50930e570"
        ),
        .binaryTarget(
            name: "ChoicelyFirebase",
            url: "https://github.com/choicely/choicely-sdk-ios/releases/download/2.4.0/ChoicelyFirebase.xcframework.zip",
            checksum: "071e610d3e0f1793527aabba8b577465bb377f3931f68daa84ec7b634200c30b"
        ),
        .binaryTarget(
            name: "ChoicelyShop",
            url: "https://github.com/choicely/choicely-sdk-ios/releases/download/2.4.0/ChoicelyShop.xcframework.zip",
            checksum: "58128d9b00c6df82bf873317d9f1facc8a939092e321ad012f962b20ded68397"
        ),
        .binaryTarget(
            name: "ChoicelyAd",
            url: "https://github.com/choicely/choicely-sdk-ios/releases/download/2.4.0/ChoicelyAd.xcframework.zip",
            checksum: "564e35e735336f43402416d02eb872f546c943e7c536bc3356813e9c67a7e37e"
        ),
        .binaryTarget(
            name: "ChoicelyReactNativeEngine",
            url: "https://github.com/choicely/choicely-sdk-ios/releases/download/2.4.0/ChoicelyReactNativeEngine.xcframework.zip",
            checksum: "4f77f7a302be95d8778446088e5fcce222195beb23355ab571d4e1318ebc0e01"
        ),
        .binaryTarget(
            name: "hermesvm",
            url: "https://github.com/choicely/choicely-sdk-ios/releases/download/2.4.0/hermesvm.xcframework.zip",
            checksum: "65dd279116e842a525fb437aa4223b7c05c4b2339fc8194f63df1504c5469f7a"
        ),
        .binaryTarget(
            name: "rnllama",
            url: "https://github.com/choicely/choicely-sdk-ios/releases/download/2.4.0/rnllama.xcframework.zip",
            checksum: "7e43612f6af0c74b5b03b09160e6a7bbc44b8e0ac1d41671aa1a19356f3ed36c"
        ),
        .binaryTarget(
            name: "libavcodec",
            url: "https://github.com/choicely/choicely-sdk-ios/releases/download/2.4.0/libavcodec.xcframework.zip",
            checksum: "062c24912e3a2444f924c38f13b1e09e5797ef67f92aaaad74067e933b3fcd88"
        ),
        .binaryTarget(
            name: "libavformat",
            url: "https://github.com/choicely/choicely-sdk-ios/releases/download/2.4.0/libavformat.xcframework.zip",
            checksum: "a83a48ed79b489e7a2f63cbfaff23f0b8f04ef4cd7d8acde2e8bb5d653e9e342"
        ),
        .binaryTarget(
            name: "libavutil",
            url: "https://github.com/choicely/choicely-sdk-ios/releases/download/2.4.0/libavutil.xcframework.zip",
            checksum: "0915bee1b823f194950bfb9d74af7d4af4a4db127823c307c95ca4e00b37f5ad"
        ),
        .binaryTarget(
            name: "libswresample",
            url: "https://github.com/choicely/choicely-sdk-ios/releases/download/2.4.0/libswresample.xcframework.zip",
            checksum: "724a4242c77ecf3d764db31a54466e38ab9ceab48f7ed315f1d07c165924fb13"
        ),
        .binaryTarget(
            name: "ChoicelyReactNative",
            url: "https://github.com/choicely/choicely-sdk-ios/releases/download/2.4.0/ChoicelyReactNative.xcframework.zip",
            checksum: "61856e11e1b345939d57ddd10ae26836d5d0aa58ba591c005907fb96ca5d29de"
        )
    ]
)
