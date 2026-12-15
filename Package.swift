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
            url: "https://github.com/choicely/choicely-sdk-ios/releases/download/2.5.0/ChoicelyCore.xcframework.zip",
            checksum: "833dc6e0632da3a30492c05dabb247bda7b265c0815b465aa7c081a5cc470736"
        ),
        .binaryTarget(
            name: "ChoicelyMap",
            url: "https://github.com/choicely/choicely-sdk-ios/releases/download/2.5.0/ChoicelyMap.xcframework.zip",
            checksum: "afd305ea41faef6e4afc73bccd6eff8561ddc844786e31a3288541435d3e026b"
        ),
        .binaryTarget(
            name: "ChoicelyFirebase",
            url: "https://github.com/choicely/choicely-sdk-ios/releases/download/2.5.0/ChoicelyFirebase.xcframework.zip",
            checksum: "45ff6d5d174ddae8ad3ee9d8a88a7414d180215b99c0ecfb43af385561df4fe1"
        ),
        .binaryTarget(
            name: "ChoicelyShop",
            url: "https://github.com/choicely/choicely-sdk-ios/releases/download/2.5.0/ChoicelyShop.xcframework.zip",
            checksum: "c0f62610b84532014f7cbd67744a5414d1f24e1a64dc3c96677c8f70e1e90023"
        ),
        .binaryTarget(
            name: "ChoicelyAd",
            url: "https://github.com/choicely/choicely-sdk-ios/releases/download/2.5.0/ChoicelyAd.xcframework.zip",
            checksum: "cd6257e338e6bb761df9c9172978d47a10a929fdfc86a7b444ba03b6cabe3acc"
        ),
        .binaryTarget(
            name: "ChoicelyReactNativeEngine",
            url: "https://github.com/choicely/choicely-sdk-ios/releases/download/2.5.0/ChoicelyReactNativeEngine.xcframework.zip",
            checksum: "4fb631edd6474291ea05eb04ec01d18c269a9e173b0999921f7b8855f78d5fe8"
        ),
        .binaryTarget(
            name: "hermesvm",
            url: "https://github.com/choicely/choicely-sdk-ios/releases/download/2.5.0/hermesvm.xcframework.zip",
            checksum: "191cb64112336bd032b030c78ae6744570551223ba6c3f921872899b17f5bbac"
        ),
        .binaryTarget(
            name: "rnllama",
            url: "https://github.com/choicely/choicely-sdk-ios/releases/download/2.5.0/rnllama.xcframework.zip",
            checksum: "4df9461bffb6211cb93a140af2bd296fd933c9ef2111f9dad2c16d24092712c8"
        ),
        .binaryTarget(
            name: "libavcodec",
            url: "https://github.com/choicely/choicely-sdk-ios/releases/download/2.5.0/libavcodec.xcframework.zip",
            checksum: "8d2f8c2d79d3faf401d47a5abca2177cad02d0658755e10fbe3ecef5c4846b24"
        ),
        .binaryTarget(
            name: "libavformat",
            url: "https://github.com/choicely/choicely-sdk-ios/releases/download/2.5.0/libavformat.xcframework.zip",
            checksum: "baac6d06dbd469e0dce6835e5acb12bf89cd4a896f9e1bd35975dfc6b21b0a74"
        ),
        .binaryTarget(
            name: "libavutil",
            url: "https://github.com/choicely/choicely-sdk-ios/releases/download/2.5.0/libavutil.xcframework.zip",
            checksum: "ba23869d74772a312daf423715f0d24adadc8f846248ea9b90a98c63011d6c5d"
        ),
        .binaryTarget(
            name: "libswresample",
            url: "https://github.com/choicely/choicely-sdk-ios/releases/download/2.5.0/libswresample.xcframework.zip",
            checksum: "5836601780143a9996c83e49c669e5ea5b174c8f7260eb2270c2860aaa331786"
        ),
        .binaryTarget(
            name: "ChoicelyReactNative",
            url: "https://github.com/choicely/choicely-sdk-ios/releases/download/2.5.0/ChoicelyReactNative.xcframework.zip",
            checksum: "8abeb0fe4ee2f8172931258ee5911857b62c6017473e6043997f5011b65a8ddc"
        )
    ]
)
