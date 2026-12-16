// swift-tools-version: 6.2
import PackageDescription

// Used only by Expo's Swift Package Manager autolinking (SDK 59+). CocoaPods
// builds still use ios/ExpoImageCropTool.podspec.
//
// The plugin builds this manifest through a symlink at
// `<app>/ios/build/generated/autolinking/expo/direct/@bsky.app/expo-image-crop-tool`,
// so `../../ExpoModulesCoreHeaders` resolves against that symlink, not this directory.
let package = Package(
  name: "expo-image-crop-tool",
  platforms: [
    .iOS("16.4")
  ],
  products: [
    .library(name: "ExpoImageCropTool", targets: ["ExpoImageCropTool"])
  ],
  dependencies: [
    .package(path: "../../ExpoModulesCoreHeaders"),
    .package(url: "https://github.com/guoyingtao/Mantis", from: "3.1.1")
  ],
  targets: [
    .target(
      name: "ExpoImageCropTool",
      dependencies: [
        .product(name: "ExpoModulesCoreHeaders", package: "ExpoModulesCoreHeaders"),
        .product(name: "Mantis", package: "Mantis")
      ],
      path: "ios",
      exclude: ["ExpoImageCropTool.podspec"]
    )
  ],
  swiftLanguageModes: [.v5]
)
