// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "cerebras-api",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Cerebras", targets: ["Cerebras"]),
        .library(name: "Cerebras HTTP Client", targets: ["Cerebras HTTP Client"]),
        .library(name: "Cerebras Streaming", targets: ["Cerebras Streaming"]),
        .library(name: "Cerebras Test Support", targets: ["Cerebras Test Support"]),
    ],
    traits: [
        .trait(name: "HTTPClient", description: "Cerebras HTTP Client: the origin and the bearer token over http-client"),
        .trait(name: "Streaming", description: "Cerebras Streaming: chat completions and completions read as they arrive, over server-sent events"),
        .trait(name: "Generator", description: "Cerebras Generator: writes Sources/Cerebras/Generated from the pinned description"),
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/interface", branch: "main"),
        .package(url: "https://github.com/rule-codes/http", branch: "main"),
        .package(url: "https://github.com/rule-codes/http-router", branch: "main", traits: ["Either", "Form", "Interface", "JSON"]),
        .package(url: "https://github.com/rule-codes/form", branch: "main", traits: ["Macros"]),
        .package(
            url: "https://github.com/rule-codes/openapi",
            branch: "main",
            traits: [.trait(name: "Command", condition: .when(traits: ["Generator"]))]
        ),
        .package(
            url: "https://github.com/rule-codes/http-client",
            branch: "main",
            traits: [.trait(name: "Interface", condition: .when(traits: ["HTTPClient"]))]
        ),
        .package(url: "https://github.com/rule-codes/json", branch: "main", traits: ["Macros"]),
        .package(url: "https://github.com/rule-codes/whatwg-html", branch: "main"),
        .package(url: "https://github.com/rule-codes/coder", branch: "main", traits: ["Macros", "Syntax"]),
        .package(url: "https://github.com/rule-codes/byte", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-3986", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-6750", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-9110", branch: "main"),
    ],
    targets: [
        .target(
            name: "Cerebras",
            dependencies: [
                .product(name: "Interface", package: "interface"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Form", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router JSON", package: "http-router"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json"),
                .product(name: "Form", package: "form"),
                .product(name: "Form Macros", package: "form"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Byte", package: "byte"),
            ]
        ),
        .target(
            name: "Cerebras HTTP Client",
            dependencies: [
                .target(name: "Cerebras"),
                .product(name: "HTTP Client", package: "http-client", condition: .when(traits: ["HTTPClient"])),
                .product(name: "HTTP Client Interface", package: "http-client", condition: .when(traits: ["HTTPClient"])),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986", condition: .when(traits: ["HTTPClient"])),
                .product(name: "IETF RFC 6750", package: "ietf-rfc-6750", condition: .when(traits: ["HTTPClient"])),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110", condition: .when(traits: ["HTTPClient"])),
            ]
        ),
        .target(
            name: "Cerebras Streaming",
            dependencies: [
                .target(name: "Cerebras"),
                .product(name: "Byte", package: "byte", condition: .when(traits: ["Streaming"])),
                .product(name: "HTTP", package: "http", condition: .when(traits: ["Streaming"])),
                .product(name: "HTTP Router", package: "http-router", condition: .when(traits: ["Streaming"])),
                .product(name: "HTTP Router Interface", package: "http-router", condition: .when(traits: ["Streaming"])),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110", condition: .when(traits: ["Streaming"])),
                .product(name: "JSON", package: "json", condition: .when(traits: ["Streaming"])),
                .product(name: "WHATWG HTML", package: "whatwg-html", condition: .when(traits: ["Streaming"])),
                .product(name: "WHATWG HTML Server Sent Events", package: "whatwg-html", condition: .when(traits: ["Streaming"])),
            ]
        ),
        .target(
            name: "Cerebras Test Support",
            dependencies: [
                .target(name: "Cerebras"),
                .product(name: "Interface Test Support", package: "interface"),
                .product(name: "JSON", package: "json"),
            ]
        ),
        .testTarget(
            name: "Cerebras Tests",
            dependencies: [
                .target(name: "Cerebras"),
                .target(name: "Cerebras HTTP Client"),
                .target(name: "Cerebras Streaming"),
                .target(name: "Cerebras Test Support"),
                .product(name: "Interface", package: "interface"),
                .product(name: "Interface Test Support", package: "interface"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Client", package: "http-client"),
                .product(name: "HTTP Client Interface", package: "http-client"),
                .product(name: "Byte", package: "byte"),
                .product(name: "JSON", package: "json"),
                .product(name: "IETF RFC 6750", package: "ietf-rfc-6750"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
            ]
        ),
        .testTarget(
            name: "Cerebras Call Tests",
            dependencies: [
                .target(name: "Cerebras"),
                .target(name: "Cerebras Test Support"),
                .product(name: "Interface Test Support", package: "interface"),
            ]
        ),
        .executableTarget(
            name: "Cerebras Generator",
            dependencies: [
                .product(name: "OpenAPI Interface Command", package: "openapi", condition: .when(traits: ["Generator"]))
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
