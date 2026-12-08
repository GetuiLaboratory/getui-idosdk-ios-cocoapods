// swift-tools-version:5.3
import PackageDescription

let package = Package(
    name: "GTCountSDK",
    platforms: [.iOS(.v8)],
    products: [
        .library(name: "GTCountSDK", targets: ["GCIDOSDKSupport"])
    ],
    dependencies: [
        .package(
            url: "https://github.com/GetuiLaboratory/getui-gtcsdk-ios-cocoapods.git",
            .branch("main")
        )
    ],
    targets: [
        .target(
            name: "GCIDOSDKSupport",
            dependencies: [
                "GTCountSDK",
                .product(name: "GTCommonSDK", package: "getui-gtcsdk-ios-cocoapods")
            ],
            linkerSettings: [
                .linkedFramework("SystemConfiguration"),
                .linkedFramework("CFNetwork"),
                .linkedFramework("CoreTelephony"),
                .linkedFramework("CoreLocation"),
                .linkedFramework("AVFoundation"),
                .linkedFramework("Security"),
                .linkedLibrary("z"),
                .linkedLibrary("sqlite3"),
                .linkedLibrary("c++"),
                .linkedLibrary("resolv")
            ]
        ),
        .binaryTarget(name: "GTCountSDK", path: "GTCountSDK.xcframework")
    ]
)
