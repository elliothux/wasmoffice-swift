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
            url: "https://github.com/elliothux/wasmoffice/releases/download/v0.0.5/WasmOffice.xcframework.zip",
            checksum: "1a0c529c893d99a39efc9d8163a4c75351fdd47cca0a9be36365cb66f89493a2"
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
