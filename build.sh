#!/bin/bash

# SweetCrush Build Script
# Usage: ./build.sh [debug|release] [apk|appbundle]

set -e

BUILD_TYPE=${1:-release}
OUTPUT_FORMAT=${2:-apk}

echo "╔════════════════════════════════════════════════════════════╗"
echo "║          SweetCrush Game - Build Script                    ║"
echo "║          Build Type: $BUILD_TYPE                              ║"
echo "║          Output: $OUTPUT_FORMAT                            ║"
echo "╚════════════════════════════════════════════════════════════╝"
echo ""

# Verify Flutter installation
echo "🔍 Checking Flutter installation..."
flutter --version
echo ""

# Get dependencies
echo "📦 Fetching dependencies..."
flutter pub get
echo ""

# Clean previous builds
echo "🧹 Cleaning previous builds..."
flutter clean
echo ""

# Build APK or App Bundle
if [ "$OUTPUT_FORMAT" == "appbundle" ]; then
    echo "📦 Building App Bundle ($BUILD_TYPE)..."
    flutter build appbundle --$BUILD_TYPE
    OUTPUT_PATH="build/app/outputs/bundle/${BUILD_TYPE}/app-${BUILD_TYPE}.aab"
else
    echo "📦 Building APK ($BUILD_TYPE)..."
    flutter build apk --$BUILD_TYPE
    OUTPUT_PATH="build/app/outputs/flutter-apk/app-${BUILD_TYPE}.apk"
fi

echo ""
echo "✅ Build completed successfully!"
echo ""
echo "📁 Output Location:"
echo "   $OUTPUT_PATH"
echo ""

if [ -f "$OUTPUT_PATH" ]; then
    SIZE=$(du -sh "$OUTPUT_PATH" | cut -f1)
    echo "📊 File Size: $SIZE"
    echo ""
    echo "✨ Ready to distribute or install!"
    
    if [ "$OUTPUT_FORMAT" == "apk" ] && [ "$BUILD_TYPE" == "release" ]; then
        echo ""
        echo "🎮 To install on device:"
        echo "   adb install -r $OUTPUT_PATH"
    fi
else
    echo "❌ Build failed - output file not found"
    exit 1
fi

echo ""
echo "🎉 Build process complete!"
