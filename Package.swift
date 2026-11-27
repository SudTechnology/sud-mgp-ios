// swift-tools-version:5.3
import PackageDescription

let package = Package(
    name: "SudGIP",
    platforms: [.iOS("11.0")],
    products: [
        .library(name: "SudGIP", targets: ["SudGIP"])
    ],
    targets: [
        .binaryTarget(
            name: "SudGIP",
            url: "https://resource.sud.tech/developer/sdk/ios/SudGIP-iOS-1.6.10.1457.zip",
            checksum: "e2073a0b4827ede9640c3ce384fd10d85b1548ecdc5dbe0de12d7566c082a882"
        )
    ]
)
