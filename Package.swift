// swift-tools-version: 6.2

import PackageDescription

let package = Package(
	name: "SwiftUtilities",
	platforms: [
		.macOS(.v15),
	],
	products: [
		.library(name: "SwiftUtilities", targets: ["SwiftUtilities"]),
	],
	targets: [
		.target(name: "SwiftUtilities"),
	]
)
