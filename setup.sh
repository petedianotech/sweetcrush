#!/bin/bash

# SweetCrush Complete Setup Script for Linux/Mac

echo "╔═══════════════════════════════════════════════════════════════╗"
echo "║       SweetCrush Game - Complete Setup & Build Guide          ║"
echo "╚═══════════════════════════════════════════════════════════════╝"
echo ""

# Check for Flutter
echo "🔍 Checking Flutter installation..."
if ! command -v flutter &> /dev/null; then
    echo "❌ Flutter not found. Install it from https://flutter.dev"
    exit 1
fi

flutter --version
echo "✅ Flutter found!"
echo ""

# Check for Java
echo "🔍 Checking Java installation..."
if ! command -v java &> /dev/null; then
    echo "❌ Java not found. Install JDK 11 or higher"
    exit 1
fi

java -version &> /dev/true
echo "✅ Java found!"
echo ""

# Run flutter doctor
echo "🏥 Running Flutter Doctor..."
flutter doctor
echo ""

# Setup project
echo "📦 Setting up SweetCrush project..."
cd "$(dirname "$0")"

# Get dependencies
echo "📚 Fetching Flutter dependencies..."
flutter pub get
echo "✅ Dependencies fetched!"
echo ""

# Check for keystore
echo "🔐 Checking for signing keystore..."
if [ ! -f "$HOME/.android/sweetcrush-key.jks" ]; then
    echo ""
    echo "⚠️  No signing keystore found!"
    echo "To build a signed APK, generate a keystore:"
    echo ""
    echo "   keytool -genkey -v -keystore ~/.android/sweetcrush-key.jks \\"
    echo "     -keyalg RSA -keysize 2048 -validity 10000 \\"
    echo "     -alias sweetcrush-key"
    echo ""
else
    echo "✅ Signing keystore found!"
    
    # Check for key.properties
    if [ ! -f "android/key.properties" ]; then
        echo ""
        echo "⚠️  No key.properties file found!"
        echo "Create android/key.properties with:"
        echo ""
        echo "   storePassword=YOUR_KEYSTORE_PASSWORD"
        echo "   keyPassword=YOUR_KEY_PASSWORD"
        echo "   keyAlias=sweetcrush-key"
        echo "   storeFile=$HOME/.android/sweetcrush-key.jks"
        echo ""
    else
        echo "✅ key.properties found!"
    fi
fi
echo ""

# Test build
echo "🧪 Testing debug build..."
if flutter build apk --debug 2>/dev/null; then
    echo "✅ Debug build successful!"
    echo ""
    ls -lh build/app/outputs/flutter-apk/app-debug.apk
    echo ""
else
    echo "⚠️  Debug build failed. Run 'flutter doctor' for more info"
    exit 1
fi
echo ""

echo "╔═══════════════════════════════════════════════════════════════╗"
echo "║                    Setup Complete! 🎉                         ║"
echo "╚═══════════════════════════════════════════════════════════════╝"
echo ""
echo "📱 Next steps:"
echo ""
echo "1️⃣  Add sound files to assets/sounds/"
echo "   - match.wav, combo.wav, level_complete.wav, level_fail.wav"
echo "   - button_click.wav, background.wav"
echo ""
echo "2️⃣  Add Fredoka font to assets/fonts/"
echo "   - Fredoka-Regular.ttf, Fredoka-Bold.ttf, Fredoka-SemiBold.ttf"
echo ""
echo "3️⃣  Build signed APK:"
echo "   ./build.sh release apk"
echo ""
echo "4️⃣  Install on device"
echo "   adb install -r build/app/outputs/flutter-apk/app-release.apk"
echo ""
echo "For detailed instructions, see: BUILD_GUIDE.md"
echo ""
