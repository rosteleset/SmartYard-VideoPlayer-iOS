// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "SmartYardVideoPlayer",
    platforms: [.iOS(.v13)],
    products: [.library(name: "SmartYardVideoPlayer", targets: ["SmartYardVideoPlayer"])],
    dependencies: [
        .package(url: "https://github.com/rosteleset/SYiOSLegacyDependencies.git", exact: "1.0.0"),
        .package(url: "https://github.com/SnapKit/SnapKit.git", exact: "5.7.1"),
        .package(url: "https://github.com/ReactiveX/RxSwift.git", exact: "6.9.0"),
        .package(url: "https://github.com/airbnb/lottie-spm.git", exact: "4.4.1"),
        .package(url: "https://github.com/onevcat/Kingfisher.git", exact: "7.12.0"),
        .package(url: "https://github.com/stasel/WebRTC.git", exact: "139.0.0")
    ],
    targets: [
        .target(
            name: "SmartYardVideoPlayer",
            dependencies: [
                .product(name: "TouchAreaInsets", package: "syioslegacydependencies"),
                .product(name: "SnapKit", package: "SnapKit"),
                .product(name: "RxSwift", package: "RxSwift"),
                .product(name: "RxCocoa", package: "RxSwift"),
                .product(name: "Lottie", package: "lottie-spm"),
                .product(name: "Kingfisher", package: "Kingfisher"),
                .product(name: "WebRTC", package: "WebRTC")
            ],
            path: ".",
            exclude: ["LICENSE", "README.md"],
            resources: [
                .process("Resources"),
                .process("UI/PeriodPickerCell/VideoPeriodPickerCell.xib")
            ]
        )
    ]
)
