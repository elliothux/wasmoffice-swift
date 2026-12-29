// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "WasmOffice",
    platforms: [
        .macOS(.v13),
    ],
    products: [
        .library(
            name: "WasmOffice",
            targets: ["WasmOffice"]
        ),
    ],
    targets: [
        .binaryTarget(
            name: "CWasmOffice",
            url: "https://github.com/elliothux/wasmoffice/releases/download/v0.0.6/WasmOffice.xcframework.zip",
            checksum: "afa9ec1a4ac6747b1129e1270c6486606f4366e5a66d28c2e0056fd88ddf7ed5"
        ),
        .target(
            name: "WasmOffice",
            dependencies: ["CWasmOffice"],
            linkerSettings: [
                .linkedLibrary("m"),
            ]
        ),
    ]
)
