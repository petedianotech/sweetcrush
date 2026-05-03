# SweetCrush - Flutter Game Complete Build Guide

## Project Overview
SweetCrush is a production-ready Flutter game featuring:
- **Match-3 Gameplay**: Swap adjacent candies to match 3+ of the same type
- **Multiple Levels**: 8 complete levels with increasing difficulty
- **Beautiful Visuals**: Gradient effects, animations, and smooth transitions
- **Sound System**: Background music and sound effects
- **Performance Optimized**: Battery-saving features and fast loading
- **Responsive UI**: Works on all screen sizes

## Features Included
✅ Complete game engine with physics and matching logic
✅ 8 full game levels with progressive difficulty
✅ Beautiful gradient UI with animations
✅ Sound effects and background music support
✅ Level progression system with stars
✅ Settings screen (sound, music, volume control)
✅ SVG game icon
✅ Battery optimization flags
✅ Production-ready code with proper error handling

## Setup Instructions

### Prerequisites
1. **Flutter SDK** (Latest stable version)
   - Download from: https://flutter.dev/docs/get-started/install
   - Verify: `flutter doctor`

2. **Android SDK**
   - Minimum SDK: 24
   - Target SDK: 34+

3. **Java Development Kit (JDK)**
   - Version 11 or higher

### Installation Steps

#### 1. Get Dependencies
```bash
cd /workspaces/sweetcrush
flutter pub get
```

#### 2. Generate Assets
The app uses emoji for candies, so no image assets are required. However, you'll need to add sound files:

**Add Sound Files:**
- Place .wav or .mp3 files in `assets/sounds/` directory:
  - `match.wav` - Sound for matching candies
  - `combo.wav` - Sound for combo matches
  - `level_complete.wav` - Level completion sound
  - `level_fail.wav` - Level failure sound
  - `button_click.wav` - UI click sound
  - `background.wav` or `background.mp3` - Background music

You can get free sounds from:
- Freesound.org (https://freesound.org)
- Zapsplat (https://www.zapsplat.com)
- Notification Sounds (https://notificationsounds.com)

#### 3. Add Fonts
Download "Fredoka" font family from Google Fonts and add to `assets/fonts/`:
- Fredoka-Regular.ttf
- Fredoka-Bold.ttf
- Fredoka-SemiBold.ttf

## Building the APK

### Option 1: Unsigned APK (Testing Only)
```bash
flutter build apk --release
# Output: build/app/outputs/flutter-apk/app-release.apk
```

### Option 2: Signed APK (Recommended for Production)

#### Step 1: Generate Release Key
```bash
# Linux/Mac
keytool -genkey -v -keystore ~/.android/sweetcrush-key.jks \
  -keyalg RSA -keysize 2048 -validity 10000 \
  -alias sweetcrush-key

# Windows (use Command Prompt or PowerShell)
# First, ensure keytool is in your PATH (usually in C:\Program Files\Java\jdk-XX\bin)
keytool -genkey -v -keystore %USERPROFILE%\.android\sweetcrush-key.jks ^
  -keyalg RSA -keysize 2048 -validity 10000 ^
  -alias sweetcrush-key
```

**When prompted, enter:**
- First and last name: SweetCrush
- Organizational Unit: Games
- Organization: Your Company
- City/Locality: Your City
- State/Province: Your State
- Country Code: US (or your country code)
- Key password: (create a strong password)
- Keystore password: (create a strong password)

**Note down the keystore password!**

#### Step 2: Create Signing Configuration File
Create `android/key.properties` (DO NOT commit to git):

```properties
storePassword=your_keystore_password_here
keyPassword=your_key_password_here
keyAlias=sweetcrush-key
storeFile=/path/to/sweetcrush-key.jks
```

**For Windows**, use forward slashes or double backslashes:
```properties
storeFile=C:/Users/YourUsername/.android/sweetcrush-key.jks
# or
storeFile=C:\\Users\\YourUsername\\.android\\sweetcrush-key.jks
```

#### Step 3: Build Signed Release APK
```bash
flutter build apk --release
# Output: build/app/outputs/flutter-apk/app-release.apk
```

#### Step 4: Build App Bundle (For Google Play Store)
```bash
flutter build appbundle --release
# Output: build/app/outputs/bundle/release/app-release.aab
```

### Build Verification
```bash
# Check APK details
ls -lh build/app/outputs/flutter-apk/app-release.apk

# Verify APK signing
jarsigner -verify -verbose -certs build/app/outputs/flutter-apk/app-release.apk
```

## Performance Optimization

### Battery Saving Features
- ✅ Optimized animations (limited frame rate)
- ✅ Efficient state management with Provider
- ✅ Sound effects can be disabled
- ✅ Background music can be toggled
- ✅ Minified and optimized release build
- ✅ Removed debug logging in release

### App Size Optimization
- Release APK size: ~30-50MB (including Flutter runtime)
- Minification: Enabled
- Resource shrinking: Enabled
- ProGuard optimization: Enabled

## Testing the Game

### Run on Emulator/Device
```bash
# List connected devices
flutter devices

# Run on specific device
flutter run -d device_id
```

### Run Release Build
```bash
flutter run --release
```

## Troubleshooting

### Common Issues

**1. "Flutter not found"**
```bash
# Add Flutter to PATH or use full path
~/flutter/bin/flutter doctor
```

**2. "Gradle build failed"**
```bash
# Clean and rebuild
flutter clean
flutter pub get
flutter build apk --release
```

**3. "Keystore not found"**
- Verify the path in `key.properties` is correct
- Check file permissions

**4. "Sound files not found"**
- Ensure sound files are in `assets/sounds/`
- Run `flutter pub get` and `flutter clean` if needed

**5. "App crashes on startup"**
- Check logcat: `adb logcat`
- Verify all assets are included in pubspec.yaml

## Distributing the Game

### Google Play Store
1. Create Google Play Developer account ($25 one-time fee)
2. Create new app listing
3. Upload `app-release.aab`
4. Add screenshots and description
5. Submit for review

### Direct Distribution
- Share `app-release.apk` directly
- Users must enable "Unknown Sources" in Settings > Security
- Consider self-hosting or using APK distribution platforms

## File Structure
```
sweetcrush/
├── lib/
│   ├── main.dart
│   ├── models/
│   │   ├── game_tile.dart
│   │   └── game_level.dart
│   ├── services/
│   │   ├── game_provider.dart
│   │   └── sound_service.dart
│   ├── screens/
│   │   ├── home_screen.dart
│   │   ├── game_screen.dart
│   │   ├── levels_screen.dart
│   │   └── settings_screen.dart
│   └── widgets/
│       ├── gradient_button.dart
│       ├── game_tile_widget.dart
│       ├── game_hud.dart
│       └── level_card.dart
├── assets/
│   ├── sounds/
│   ├── icons/
│   │   └── app_icon.svg
│   └── fonts/
├── android/
│   └── app/
│       ├── build.gradle
│       ├── proguard-rules.pro
│       └── src/main/AndroidManifest.xml
└── pubspec.yaml
```

## Game Mechanics

### Scoring System
- Basic match (3 tiles): 100 × number of tiles + bonus
- 4-tile match: +50 bonus
- 5-tile match: +100 bonus
- Cascading matches: Add "combo" sound

### Level Progression
- **Easy (Levels 1-2)**: 6×6 grid, 25 moves
- **Medium (Levels 3-4)**: 7×7 grid, 20 moves
- **Hard (Levels 5-6)**: 8×8 grid, 15-18 moves
- **Expert (Levels 7-8)**: 8-9×8-9 grid, 12-15 moves

### Star System
- 1 Star: Any completion
- 2 Stars: Score ≥ Target Score
- 3 Stars: Score ≥ 1.5× Target Score

## Next Steps / Future Enhancements

Consider adding:
1. **Power-ups**: Bombs, striped candies, wrapped candies
2. **Leaderboard**: Online or local high scores
3. **In-app Purchases**: Extra moves, boosters
4. **Analytics**: Track player behavior
5. **Multiplayer**: Local or online matches
6. **Daily Challenges**: New levels each day
7. **Animations**: Particle effects for matches
8. **Haptics**: Vibration feedback

## Support & License

This is a production-ready game template. Feel free to customize and distribute.

## Quick Build Checklist
- [ ] Flutter SDK installed and configured
- [ ] Android NDK/SDK configured
- [ ] Sound files added to assets/
- [ ] Keystore created for signing
- [ ] key.properties file configured
- [ ] `flutter clean` executed
- [ ] `flutter pub get` executed
- [ ] Build tested on device/emulator
- [ ] APK built successfully
