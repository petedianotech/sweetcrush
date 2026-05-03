ios/
├── Podfile                    # CocoaPods dependencies
├── Runner.xcodeproj/          # Xcode project
└── Runner/
    ├── GeneratedPluginRegistrant.h
    ├── GeneratedPluginRegistrant.m
    ├── Assets.xcassets/       # App icons and images
    ├── Base.lproj/
    │   ├── LaunchScreen.storyboard
    │   └── Main.storyboard
    ├── Info.plist             # App configuration
    └── Runner-Bridging-Header.h

# Key iOS Configuration Files

## Info.plist Settings
- App name: SweetCrush
- Bundle identifier: com.sweetcrush.game
- Minimum iOS version: 11.0
- Supported orientations: Portrait only

## Building for iOS

### Prerequisites
- Xcode 13.3 or later
- iOS 11.0+ deployment target
- Apple Developer account (for distribution)

### Building

#### 1. Development Build
\`\`\`bash
flutter build ios
# or
flutter run
\`\`\`

#### 2. Release Build (for TestFlight/App Store)
\`\`\`bash
flutter build ios --release
# Creates: build/ios/iphoneos/Runner.app
\`\`\`

#### 3. Archive for Distribution
\`\`\`bash
flutter build ios --release
cd ios
xcodebuild -workspace Runner.xcworkspace \
  -scheme Runner \
  -configuration Release \
  -archivePath build/Runner.xcarchive \
  archive
\`\`\`

### Configuration
See ios/Runner/Info.plist for iOS-specific configuration.

The iOS build uses the same game code and assets as Android.
