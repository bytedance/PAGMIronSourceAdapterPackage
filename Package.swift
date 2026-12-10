// swift-tools-version: 5.4
import PackageDescription

let package = Package(
    name: "PAGMIronSourceAdapter",
    platforms: [.iOS(.v13)],
    products: [
        .library(name: "PAGMIronSourceAdapter", targets: ["PAGMIronSourceAdapterStandard"]),
        .library(name: "PAGMIronSourceAdapterCustom", targets: ["PAGMIronSourceAdapter"]),
    ],
    dependencies: [
        .package(url: "https://github.com/ironsource-mobile/LevelPlay-Swift-Package.git", .exact("9.8.0")),
    ],
    targets: [
        .binaryTarget(name: "PAGMIronSourceAdapter", url: "https://sf16-fe-tos-sg.i18n-pglstatp.com/obj/pangle-sdk-static-va/SPM/PAGMIronSourceAdapter/9.8.0.0/revisions/2f4c592d25ab6d173153faea93f516be8483b5777e0d0b06f0e25b604a91a459/normalized/f57b6c212e3f2e1a10cc45e5a3f2676de5a90ce63858ca51dcada8523d2675de/PAGMIronSourceAdapter.xcframework.zip", checksum: "2f4c592d25ab6d173153faea93f516be8483b5777e0d0b06f0e25b604a91a459"),
        .target(
            name: "PAGMIronSourceAdapterStandard",
            dependencies: [
                .target(name: "PAGMIronSourceAdapter"),
                .product(name: "UnityMediationSDK", package: "levelplay-swift-package"),
            ]),
    ]
)
