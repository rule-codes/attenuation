// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "attenuation",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Attenuation", targets: ["Attenuation"])
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/quantity", branch: "main"),
        .package(url: "https://github.com/rule-codes/numeric", branch: "main"),
    ],
    targets: [
        .target(
            name: "Attenuation",
            dependencies: [
                .product(name: "Quantity", package: "quantity"),
                .product(name: "Numeric", package: "numeric"),
            ]
        ),
        .testTarget(
            name: "Attenuation Tests",
            dependencies: [
                .target(name: "Attenuation"),
                .product(name: "Numeric", package: "numeric"),
            ]
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
    target.swiftSettings =
        (target.swiftSettings ?? []) + [
            .strictMemorySafety(),
            .enableUpcomingFeature("ExistentialAny"),
            .enableUpcomingFeature("InternalImportsByDefault"),
            .enableUpcomingFeature("MemberImportVisibility"),
            .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
            .enableUpcomingFeature("InferIsolatedConformances"),
            .enableExperimentalFeature("Lifetimes"),
            .treatAllWarnings(as: .error),
        ]
}
