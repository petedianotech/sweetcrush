# SweetCrush 🍭

A beautiful, production-ready Flutter match-3 game with battery-saving optimization and fast loading performance.

## 🎮 Game Features

- **Match-3 Gameplay**: Swap adjacent candies to match 3 or more of the same type
- **8 Complete Levels**: Progressive difficulty with varied challenges
- **Beautiful UI**: Gradient effects, smooth animations, and responsive design
- **Sound System**: Background music and sound effects (toggle-able)
- **Level Progression**: Unlock levels, earn stars (1-3), track best scores
- **Optimization**: Battery-saving features, optimized for fast loading
- **Settings Panel**: Control sound, music, and volume
- **Production Ready**: Fully functional game with proper error handling

## 📱 Screenshots

The game features:
- Beautiful gradient backgrounds
- Smooth tile/candy animations
- Floating candy decorations
- Star rating system
- Level progression UI
- Settings/configuration screen

## 🛠️ Built With

- **Framework**: Flutter 3.1+
- **State Management**: Provider
- **Audio**: audioplayers
- **UI**: Material Design 3
- **Fonts**: Google Fonts (Fredoka)
- **Icons**: SVG

## 🚀 Quick Start

### Prerequisites
- Flutter SDK (latest stable)
- Android SDK (API 24+)
- Java Development Kit (JDK 11+)

### Installation & Building

See **[BUILD_GUIDE.md](BUILD_GUIDE.md)** for complete setup and build instructions.

#### Quick Build:
```bash
# Get dependencies
flutter pub get

# Build debug APK
flutter build apk

# Build release APK (optimized)
flutter build apk --release
```

#### Build Signed APK:
```bash
# Generate keystore (one time)
keytool -genkey -v -keystore ~/.android/sweetcrush-key.jks \
  -keyalg RSA -keysize 2048 -validity 10000 \
  -alias sweetcrush-key

# Create android/key.properties with signing config
# Then build:
flutter build apk --release
```

## 📊 Game Mechanics

### Scoring System
- **Base Points**: 100 points per tile matched
- **Bonus**: +50 per extra tile (4+ matches)
- **Cascades**: Additional "combo" bonuses for chain reactions

### Levels
- **Level 1-2 (Easy)**: 6×6 grid, 1000-2000 point target, 25 moves
- **Level 3-4 (Medium)**: 7×7 grid, 3500-5000 point target, 20 moves 
- **Level 5-6 (Hard)**: 8×8 grid, 7500-10000 point target, 15 moves
- **Level 7-8 (Expert)**: 8-9×9 grid, 12500-15000 point target, 12 moves

### Star Rating
- ⭐ 1 Star: Complete level
- ⭐⭐ 2 Stars: Score ≥ target score
- ⭐⭐⭐ 3 Stars: Score ≥ 1.5× target score

## ⚙️ Performance Optimizations

### Battery Saving
✅ Optimized frame rate for animations  
✅ Efficient state management  
✅ Toggle-able sounds to reduce CPU usage  
✅ Minified and optimized release builds  
✅ No unnecessary logging in production builds  

### Fast Loading
✅ Lightweight asset management  
✅ Lazy loading of levels  
✅ Efficient grid rendering  
✅ Optimized gradient calculations  

## 📁 Project Structure

```
sweetcrush/
├── lib/
│   ├── main.dart                 # App entry point
│   ├── models/
│   │   ├── game_tile.dart        # Tile/candy model and properties
│   │   └── game_level.dart       # Level definitions and progression
│   ├── services/
│   │   ├── game_provider.dart    # Game state management (Provider)
│   │   └── sound_service.dart    # Audio management
│   ├── screens/
│   │   ├── home_screen.dart      # Home/menu screen
│   │   ├── game_screen.dart      # Main game screen
│   │   ├── levels_screen.dart    # Level selection screen
│   │   └── settings_screen.dart  # Settings/config screen
│   └── widgets/
│       ├── gradient_button.dart  # Animated gradient button
│       ├── game_tile_widget.dart # Candy tile widget with animations
│       ├── game_hud.dart         # Game HUD (score, moves, target)
│       └── level_card.dart       # Level card for level selection
├── assets/
│   ├── sounds/                   # Game sounds (add .wav/.mp3 files)
│   ├── icons/
│   │   └── app_icon.svg          # Beautiful SVG app icon
│   └── fonts/                    # Fredoka font files
├── android/
│   └── app/
│       ├── build.gradle          # Android build configuration
│       ├── proguard-rules.pro    # Release optimization rules
│       └── src/main/AndroidManifest.xml
├── pubspec.yaml                  # Flutter dependencies and config
├── analysis_options.yaml         # Linting rules
├── BUILD_GUIDE.md                # Detailed build instructions
└── README.md                     # This file
```

## 🎨 Candy Types & Colors

- 🍎 **Red** - #FF6B6B
- 🫐 **Blue** - #4D96FF  
- 🍏 **Green** - #51CF66
- 🍌 **Yellow** - #FFD93D
- 🍇 **Purple** - #B197FC
- 🍊 **Orange** - #FF922B

Special tiles (future expansions):
- 💣 **Bomb**
- 🎁 **Wrapped**
- ✨ **Striped**

## 🔧 Customization

### Adjust Game Difficulty
Edit `lib/models/game_level.dart`:
```dart
GameLevel(
  levelNumber: 1,
  gridSize: 6,        // Change grid size
  targetScore: 1000,  // Change target score
  movesLimit: 25,     // Change move limit
  difficulty: LevelDifficulty.easy,
)
```

### Change Colors & Themes
Edit `lib/main.dart` for theme colors:
```dart
colorScheme: ColorScheme.fromSeed(
  seedColor: const Color(0xFFFF6B9D),  // Change primary color
)
```

### Add Sound Files
Add .wav or .mp3 files to `assets/sounds/`:
- `match.wav` - Tile match sound
- `combo.wav` - Combo sound
- `level_complete.wav` - Victory sound
- `level_fail.wav` - Failure sound
- `button_click.wav` - UI click sound
- `background.wav` - Background music

## 📦 Distribution

### Play Store
1. Build app bundle: `flutter build appbundle --release`
2. Upload to Google Play Console
3. Complete store listing with screenshots

### Direct Download
- Share `build/app/outputs/flutter-apk/app-release.apk`
- Users enable "Unknown Sources" in Settings

## 🐛 Troubleshooting

See **[BUILD_GUIDE.md](BUILD_GUIDE.md#troubleshooting)** for detailed troubleshooting.

Common issues:
- **Build fails**: Run `flutter clean` and `flutter pub get`
- **Sounds not playing**: Add .wav files to `assets/sounds/`
- **App crashes**: Check logcat with `adb logcat`

## 🚀 Future Enhancements

- [ ] Power-ups (bombs, striped tiles, wrapped tiles)
- [ ] Online leaderboard
- [ ] In-app purchases
- [ ] Daily challenges
- [ ] Multiplayer mode
- [ ] More levels
- [ ] Particle effects
- [ ] Haptic feedback

## 📝 License

This project is open source and available under the MIT License.

## 🤝 Contributing

Feel free to fork, modify, and improve this project!

---

**Ready to play? Check [BUILD_GUIDE.md](BUILD_GUIDE.md) to build your first APK!** 🎮