// swift-tools-version: 6.3
import PackageDescription

let package = Package(
    name: "AgenticAccountingTests",
    platforms: [.macOS(.v13)],
    products: [
        .executable(
            name: "t_agentic_accounting",
            targets: ["AgenticAccountingTesting"]
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/swift-agentic/Agentic.git", branch: "master"),
        .package(url: "https://github.com/swift-agentic/AgenticPDF.git", branch: "master"),
        .package(url: "https://github.com/swift-lco/Workspace.git", branch: "master"),
        .package(url: "https://github.com/swift-lco/Path.git", branch: "master"),
        .package(url: "https://github.com/swift-lco/IO.git", branch: "master"),
        .package(url: "https://github.com/entry-compiler/Accounting.git", branch: "master"),
        .package(url: "https://github.com/swift-tooling/TestFlows.git", branch: "master"),
        .package(path: ".."),
    ],
    targets: [
        .executableTarget(
            name: "AgenticAccountingTesting",
            dependencies: [
                .product(name: "AgenticAccounting", package: "AgenticAccounting"),
                .product(name: "AgenticPDF", package: "AgenticPDF"),
                .product(name: "Accounting", package: "Accounting"),
                .product(name: "TestFlows", package: "TestFlows"),
                .product(name: "Agentic", package: "Agentic"),
                .product(name: "Workspace", package: "Workspace"),
                .product(name: "Path", package: "Path"),
                .product(name: "IO", package: "IO"),
            ]
        ),
    ],
    swiftLanguageModes: [.v6]
)
