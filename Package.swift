// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "CapgoCapacitorSupabase",
    platforms: [.iOS(.v16)],
    products: [
        .library(
            name: "CapgoCapacitorSupabase",
            targets: ["CapacitorSupabasePlugin"])
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor.git", from: "9.0.0"),
        .package(url: "https://github.com/supabase/supabase-swift.git", from: "2.0.0")
    ],
    targets: [
        .target(
            name: "CapacitorSupabasePlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor"),
                .product(name: "Supabase", package: "supabase-swift")
            ],
            path: "ios/Sources/CapacitorSupabasePlugin"),
        .testTarget(
            name: "CapacitorSupabasePluginTests",
            dependencies: ["CapacitorSupabasePlugin"],
            path: "ios/Tests/CapacitorSupabasePluginTests")
    ]
)
