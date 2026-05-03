# 🎮 SweetCrush - Getting Started Guide

Welcome to **SweetCrush**, a production-ready Flutter match-3 game! This guide will help you build and play the game.

## ⚡ Quick Start (5 minutes)

### For the impatient:
1. Download Flutter from https://flutter.dev
2. Run `flutter pub get` in the project directory
3. Add sound files to `assets/sounds/` (optional)
4. Run build script: `./build.sh release apk` (Linux/Mac) or `build.bat release apk` (Windows)
5. Install APK on device: `adb install build/app/outputs/flutter-apk/app-release.apk`

## 📚 Complete Setup (20 minutes)

### Prerequisites
- **Operating System**: Windows, macOS, or Linux
- **Flutter SDK**: Latest stable version
- **Android SDK**: API level 24 or higher  
- **Java Development Kit**: Version 11 or later
- **Storage**: 3-5GB free space for SDKs and builds

### Step-by-Step Installation

#### 1. Install Flutter SDK

**Windows:**
- Download: https://flutter.dev/docs/get-started/install/windows-mobile
- Extract to `C:\flutter` (or preferred location)
- Add `C:\flutter\bin` to System PATH environment variable
- Restart your computer

**macOS:**
```bash
git clone https://github.com/flutter/flutter.git -b stable
export PATH=$PATH:~/flutter/bin
```

**Linux:**
```bash
git clone https://github.com/flutter/flutter.git -b stable
export PATH=$PATH:~/flutter/bin
```

#### 2. Verify Flutter Installation
```bash
flutter --version
flutter doctor
```

All checks should pass (except iOS/macOS if you don't need them).

#### 3. Clone/Update SweetCrush Project
```bash
cd /workspaces/sweetcrush
flutter pub get
```

#### 4. (Optional) Add Sound Files

SweetCrush works without sounds, but for the complete experience:

1. Download royalty-free sounds from:
   - https://freesound.org
   - https://www.zapsplat.com
   - https://notificationsounds.com

2. Place in `assets/sounds/`:
   ```
   assets/sounds/
   ├── match.wav           (tile match sound)
   ├── combo.wav           (combo sound)
   ├── level_complete.wav  (victory sound)
   ├── level_fail.wav      (failure sound)
   ├── button_click.wav    (UI click)
   └── background.wav      (background music)
   ```

#### 5. (Optional) Add Custom Font

Download Fredoka font from https://fonts.google.com/specimen/Fredoka and place in:
```
assets/fonts/
├── Fredoka-Regular.ttf
├── Fredoka-Bold.ttf
└── Fredoka-SemiBold.ttf
```

## 🏗️ Building the Game

### Debug Build (Testing)
```bash
flutter build apk --debug
# Output: build/app/outputs/flutter-apk/app-debug.apk (~60MB)
```

### Release Build (Optimized)
```bash
flutter build apk --release
# Output: build/app/outputs/flutter-apk/app-release.apk (~40MB)
```

### Using Build Scripts

**Linux/macOS:**
```bash
chmod +x build.sh
./build.sh release apk      # Release APK
./build.sh release appbundle # App Bundle for Play Store
```

**Windows:**
```batch
build.bat release apk      # Release APK
build.bat release appbundle # App Bundle for Play Store
```

## 📱 Installing on Device

### Prerequisites
- Android device with USB debugging enabled
- USB cable connected to computer
- `adb` tools installed (comes with Android SDK)

### Installation Steps
```bash
# Connect device via USB
# Verify connection
adb devices

# Install APK
adb install -r build/app/outputs/flutter-apk/app-release.apk

# Or use Flutter
flutter install --release
```

After installation, "SweetCrush" appears on your home screen!

## 🎯 How to Play

### Game Objective
- Match 3 or more candies of the same type
- Reach the target score before running out of moves
- Unlock new levels by completing previous ones

### Controls
- **Swipe**: Select and swap adjacent candies
- **Tap Twice**: Deselect a candy

### Scoring
- **3 Match**: Base points
- **4+ Match**: Bonus points
- **Cascades**: Chain reactions earn "combo" bonuses

### Levels
- **8 complete levels** with increasing difficulty
- **Progressive challenges**: More complex grids, higher scores
- **Star system**: Earn up to 3 stars per level

### Settings
- Toggle sound effects
- Toggle background music
- Adjust master volume
- View game information

## ⚙️ Signing for Play Store Distribution

To publish on Google Play Store, you need a signed APK:

### 1. Generate Signing Key
```bash
# Create keystore (save password!)
keytool -genkey -v -keystore ~/.android/sweetcrush-key.jks \
  -keyalg RSA -keysize 2048 -validity 10000 \
  -alias sweetcrush-key
```

### 2. Create Configuration File
Create `android/key.properties`:
```properties
storePassword=YOUR_PASSWORD_HERE
keyPassword=YOUR_KEY_PASSWORD_HERE
keyAlias=sweetcrush-key
storeFile=/path/to/sweetcrush-key.jks
```

### 3. Build Signed Release
```bash
flutter build apk --release
# Automatically signs with keystore
```

## 🐛 Troubleshooting

### "Flutter command not found"
- **Windows**: Restart PowerShell after adding to PATH
- **Mac/Linux**: Run `export PATH=$PATH:~/flutter/bin` in terminal

### "Build failed" 
```bash
flutter clean
flutter pub get
flutter build apk --release
```

### "Sounds not playing"
- Add .wav files to `assets/sounds/`
- Run `flutter clean` and rebuild
- Check file names match code references

### "APK too large"
```bash
# Remove debug symbols to save space
flutter build apk --release --split-debug-info=info
```

### "Device not found"
```bash
# Enable USB debugging on device
# Then:
adb devices
adb install build/app/outputs/flutter-apk/app-release.apk
```

## 📊 Project Structure
```
sweetcrush/
├── lib/                    # Game source code
│   ├── main.dart          # Entry point
│   ├── models/            # Game data models
│   ├── services/          # Game logic & audio
│   ├── screens/           # UI screens
│   └── widgets/           # Reusable UI components
├── assets/                # Game assets
│   ├── sounds/            # Audio files
│   ├── icons/             # Game icon
│   └── fonts/             # Custom fonts
├── android/               # Android configuration
├── build.sh               # Linux/Mac build script
├── build.bat              # Windows build script
├── pubspec.yaml           # Flutter dependencies
└── README.md              # Project overview
```

## 🚀 Next Steps

### For Developers
1. Review [BUILD_GUIDE.md](BUILD_GUIDE.md) for advanced options
2. Check [OPTIMIZATION.md](OPTIMIZATION.md) for performance tuning
3. Modify game settings in `lib/models/game_level.dart`
4. Customize colors and themes in `lib/main.dart`

### For Distribution
1. Build signed APK (see "Signing for Play Store" above)
2. Create Google Play Developer account ($25 one-time)
3. Upload APK to Play Store
4. Add screenshots and game description
5. Submit for review

### For Enhancement
- Add more levels (currently 8)
- Implement power-ups (bombs, striped, wrapped)
- Add online leaderboard
- Implement in-app purchases
- Add daily challenges

## 📖 Documentation

- **[BUILD_GUIDE.md](BUILD_GUIDE.md)** - Complete build instructions
- **[OPTIMIZATION.md](OPTIMIZATION.md)** - Performance and battery tips
- **[README.md](README.md)** - Project overview
- **[SETUP_CHECKLIST.sh](SETUP_CHECKLIST.sh)** - Automated verification (Linux/Mac)
- **[SETUP_CHECKLIST.ps1](SETUP_CHECKLIST.ps1)** - Automated verification (Windows)

## ❓ FAQ

**Q: Can I build for iOS?**
A: Yes! Run `flutter build ios --release` once you have Xcode configured.

**Q: How do I change the game difficulty?**
A: Edit level definitions in `lib/models/game_level.dart`

**Q: Can I customize the app icon?**
A: Modify `assets/icons/app_icon.svg` and regenerate platform icons.

**Q: How do I add more levels?**
A: Add level definitions to the `getLevelProgression()` function in `lib/models/game_level.dart`

**Q: Is the source code available?**
A: Yes, all source code is in the `lib/` directory. Feel free to modify!

**Q: Can I publish on Play Store?**
A: Yes, follow the "Signing for Play Store" section above.

## 🎓 Learning Resources

- **Flutter Documentation**: https://flutter.dev/docs
- **Dart Language**: https://dart.dev
- **Material Design**: https://material.io/design
- **Provider Package**: https://pub.dev/packages/provider

## 📝 License

This project is open source and available for personal or commercial use.

## 🤝 Support

For issues or questions:
1. Check [BUILD_GUIDE.md](BUILD_GUIDE.md#troubleshooting)
2. Run `flutter doctor` to diagnose problems
3. Check Flutter documentation

---

## 🎉 Ready to Play?

```bash
# One command to get started
flutter pub get && flutter build apk --release
```

Then install and enjoy SweetCrush! 🍭

**Have fun crushing candies!** 😄
