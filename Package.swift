// swift-tools-version:5.3

import PackageDescription

enum FLEXBuildOptions {
    /// Set this to `true` to use `.unsafeFlags` to silence warnings.
    static let silenceWarnings = false
}

#if swift(>=5.9)
let platforms: [PackageDescription.SupportedPlatform] = [.iOS(.v12)]
#elseif swift(>=5.7)
let platforms: [PackageDescription.SupportedPlatform] = [.iOS(.v11)]
#else
let platforms: [PackageDescription.SupportedPlatform] = [.iOS(.v10)]
#endif

let package = Package(
    name: "FLEX",
    platforms: platforms,
    products: [
        .library(name: "FLEX", targets: ["FLEX"])
    ],
    targets: [
        .target(
            name: "FLEX",
            path: "Classes",
            exclude: [
                "Info.plist",
                "Utility/APPLE_LICENSE",
                "Network/OSCache/LICENSE.md",
                "Network/PonyDebugger/LICENSE",
                "GlobalStateExplorers/DatabaseBrowser/LICENSE",
                "GlobalStateExplorers/Keychain/SSKeychain_LICENSE",
                "GlobalStateExplorers/SystemLog/LLVM_LICENSE.TXT",
            ],
            publicHeadersPath: "Headers",
            cSettings: .headerSearchPaths + .warningFlags,
            linkerSettings: [
                .linkedFramework("CoreGraphics"),
                .linkedLibrary("sqlite3"),
                .linkedLibrary("z"),
            ]
        )
    ],
    // Required to compile FLEXSwiftInternal.mm
    cxxLanguageStandard: .gnucxx11
)

extension Array where Element == CSetting {
    static var warningFlags: [Element] {
        if FLEXBuildOptions.silenceWarnings {
            return [.unsafeFlags([
                "-Wno-deprecated-declarations",
                "-Wno-strict-prototypes",
                "-Wno-unsupported-availability-guard",
            ])]
        }

        return []
    }

    /// These are the header search paths needed for FLEX to compile, not
    /// the headers used by projects linking against FLEX.
    ///
    /// Do not modify the contents of this property by hand;
    /// Instead, run `bash generate-spm-headers.sh | grep headerSearchPath | pbcopy`
    /// and paste (and indent) the result below. Do this any time new folders are added.
    static var headerSearchPaths: [Element] {
        [
            .headerSearchPath("Classes"),
            .headerSearchPath("Classes/Core"),
            .headerSearchPath("Classes/Core/Controllers"),
            .headerSearchPath("Classes/Core/Views"),
            .headerSearchPath("Classes/Core/Views/Cells"),
            .headerSearchPath("Classes/Core/Views/Carousel"),
            .headerSearchPath("Classes/ObjectExplorers"),
            .headerSearchPath("Classes/ObjectExplorers/Sections"),
            .headerSearchPath("Classes/ObjectExplorers/Sections/Shortcuts"),
            .headerSearchPath("Classes/Network"),
            .headerSearchPath("Classes/Network/PonyDebugger"),
            .headerSearchPath("Classes/Network/OSCache"),
            .headerSearchPath("Classes/Toolbar"),
            .headerSearchPath("Classes/Manager"),
            .headerSearchPath("Classes/Manager/Private"),
            .headerSearchPath("Classes/Editing"),
            .headerSearchPath("Classes/Editing/ArgumentInputViews"),
            .headerSearchPath("Classes/Headers"),
            .headerSearchPath("Classes/ExplorerInterface"),
            .headerSearchPath("Classes/ExplorerInterface/Tabs"),
            .headerSearchPath("Classes/ExplorerInterface/Bookmarks"),
            .headerSearchPath("Classes/GlobalStateExplorers"),
            .headerSearchPath("Classes/GlobalStateExplorers/Globals"),
            .headerSearchPath("Classes/GlobalStateExplorers/Keychain"),
            .headerSearchPath("Classes/GlobalStateExplorers/FileBrowser"),
            .headerSearchPath("Classes/GlobalStateExplorers/SystemLog"),
            .headerSearchPath("Classes/GlobalStateExplorers/DatabaseBrowser"),
            .headerSearchPath("Classes/GlobalStateExplorers/RuntimeBrowser"),
            .headerSearchPath("Classes/GlobalStateExplorers/RuntimeBrowser/DataSources"),
            .headerSearchPath("Classes/ViewHierarchy"),
            .headerSearchPath("Classes/ViewHierarchy/SnapshotExplorer"),
            .headerSearchPath("Classes/ViewHierarchy/SnapshotExplorer/Scene"),
            .headerSearchPath("Classes/ViewHierarchy/TreeExplorer"),
            .headerSearchPath("Classes/Utility"),
            .headerSearchPath("Classes/Utility/Runtime"),
            .headerSearchPath("Classes/Utility/Runtime/Objc"),
            .headerSearchPath("Classes/Utility/Runtime/Objc/Reflection"),
            .headerSearchPath("Classes/Utility/Categories"),
            .headerSearchPath("Classes/Utility/Categories/Private"),
            .headerSearchPath("Classes/Utility/Keyboard")
        ]
    }
}
