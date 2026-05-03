# SweetCrush - Pre-Build Checklist & Setup Guide (Windows)

Write-Host "╔═══════════════════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║   SweetCrush Game - Pre-Build Checklist & Instructions    ║" -ForegroundColor Cyan
Write-Host "╚═══════════════════════════════════════════════════════════╝" -ForegroundColor Cyan
Write-Host ""

function Write-Step { Write-Host "[STEP]" -ForegroundColor Blue -NoNewline; Write-Host " $args" }
function Write-Check { Write-Host "[✓]" -ForegroundColor Green -NoNewline; Write-Host " $args" }
function Write-Warn { Write-Host "[!]" -ForegroundColor Yellow -NoNewline; Write-Host " $args" }
function Write-Error { Write-Host "[✗]" -ForegroundColor Red -NoNewline; Write-Host " $args" }

Write-Step "Verifying project structure..."
Write-Host ""

$requiredFiles = @(
    "pubspec.yaml"
    "lib/main.dart"
    "lib/models/game_tile.dart"
    "lib/models/game_level.dart"
    "lib/services/game_provider.dart"
    "lib/services/sound_service.dart"
    "lib/screens/home_screen.dart"
    "lib/screens/game_screen.dart"
    "lib/screens/levels_screen.dart"
    "lib/screens/settings_screen.dart"
    "lib/widgets/gradient_button.dart"
    "lib/widgets/game_tile_widget.dart"
    "lib/widgets/game_hud.dart"
    "lib/widgets/level_card.dart"
    "assets/icons/app_icon.svg"
    "analysis_options.yaml"
    "BUILD_GUIDE.md"
)

$allExist = $true
foreach ($file in $requiredFiles) {
    if ((Test-Path $file)) {
        Write-Check $file
    }
    else {
        Write-Error "MISSING: $file"
        $allExist = $false
    }
}

Write-Host ""
if ($allExist) {
    Write-Check "All project files are in place!"
    Write-Host ""
}
else {
    Write-Error "Some files are missing! Check the output above."
    exit 1
}

Write-Host ""
Write-Host "╔═══════════════════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║              Installation Instructions                    ║" -ForegroundColor Cyan
Write-Host "╚═══════════════════════════════════════════════════════════╝" -ForegroundColor Cyan
Write-Host ""

Write-Step "STEP 1: Install Flutter SDK"
Write-Host ""
Write-Host "  Download from: https://flutter.dev/docs/get-started/install/windows"
Write-Host ""
Write-Host "  After download:"
Write-Host "    1. Extract to a location (e.g., C:\flutter)"
Write-Host "    2. Add to PATH:"
Write-Host "       - Open: Edit environment variables for your account"
Write-Host "       - Add: C:\flutter\bin"
Write-Host ""
Write-Host "  Verify installation (in new PowerShell window):"
Write-Host "    flutter --version"
Write-Host "    flutter doctor"
Write-Host ""

Write-Step "STEP 2: Prepare Assets"
Write-Host ""
Write-Host "  A. Add Sound Files"
Write-Host "    Download from: https://freesound.org or https://www.zapsplat.com"
Write-Host "    Convert to .wav format"
Write-Host "    Place in: assets\sounds\"
Write-Host ""
Write-Host "    Required files:"
Write-Host "      • match.wav"
Write-Host "      • combo.wav"
Write-Host "      • level_complete.wav"
Write-Host "      • level_fail.wav"
Write-Host "      • button_click.wav"
Write-Host "      • background.wav (or .mp3)"
Write-Host ""
Write-Host "  B. Add Fonts"
Write-Host "    Download from: https://fonts.google.com/specimen/Fredoka"
Write-Host "    Extract .ttf files"
Write-Host "    Place in: assets\fonts\"
Write-Host ""
Write-Host "    Required files:"
Write-Host "      • Fredoka-Regular.ttf"
Write-Host "      • Fredoka-Bold.ttf"
Write-Host "      • Fredoka-SemiBold.ttf"
Write-Host ""

Write-Step "STEP 3: Generate Signing Key"
Write-Host ""
Write-Host "  In Command Prompt (cmd.exe):"
Write-Host ""
Write-Host "    keytool -genkey -v -keystore %USERPROFILE%\.android\sweetcrush-key.jks ^"
Write-Host "      -keyalg RSA -keysize 2048 -validity 10000 ^"
Write-Host "      -alias sweetcrush-key"
Write-Host ""
Write-Host "  When prompted:"
Write-Host "    - First & Last Name: SweetCrush"
Write-Host "    - Org Unit: Games"
Write-Host "    - Organization: YourCompany"
Write-Host "    - City: YourCity"
Write-Host "    - State: YourState"
Write-Host "    - Country: US (or your code)"
Write-Host ""
Write-Host "  IMPORTANT: Save keystore password!"
Write-Host ""

Write-Step "STEP 4: Create Signing Configuration"
Write-Host ""
Write-Host "  Create file: android\key.properties"
Write-Host ""
Write-Host "  Content (replace with your passwords):"
Write-Host ""
Write-Host "    storePassword=YOUR_KEYSTORE_PASSWORD"
Write-Host "    keyPassword=YOUR_KEY_PASSWORD"
Write-Host "    keyAlias=sweetcrush-key"
Write-Host "    storeFile=C:/Users/YourUsername/.android/sweetcrush-key.jks"
Write-Host ""

Write-Step "STEP 5: Build the Game"
Write-Host ""
Write-Host "  From project root directory:"
Write-Host ""
Write-Host "  Get dependencies:"
Write-Host "    flutter pub get"
Write-Host ""
Write-Host "  Clean previous builds:"
Write-Host "    flutter clean"
Write-Host ""
Write-Host "  Build Debug APK (for testing):"
Write-Host "    flutter build apk --debug"
Write-Host ""
Write-Host "  Build Release APK (optimized):"
Write-Host "    flutter build apk --release"
Write-Host ""
Write-Host "  Build App Bundle (for Play Store):"
Write-Host "    flutter build appbundle --release"
Write-Host ""
Write-Host "  Using build script:"
Write-Host "    build.bat release apk"
Write-Host ""

Write-Step "STEP 6: Install on Device"
Write-Host ""
Write-Host "  Connect Android device and enable USB debugging:"
Write-Host "    1. Settings > Developer Options > USB Debugging"
Write-Host "    2. Connect device via USB"
Write-Host ""
Write-Host "  Install APK:"
Write-Host "    adb install -r build\app\outputs\flutter-apk\app-release.apk"
Write-Host ""
Write-Host "  Or install automatically:"
Write-Host "    flutter install --release"
Write-Host ""

Write-Host ""
Write-Host "╔═══════════════════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║                   Build Output                           ║" -ForegroundColor Cyan
Write-Host "╚═══════════════════════════════════════════════════════════╝" -ForegroundColor Cyan
Write-Host ""
Write-Host "After successful build, APK will be in:"
Write-Host ""
Write-Host "  build\app\outputs\flutter-apk\app-release.apk"
Write-Host ""
Write-Host "File size will be approximately 30-50MB"
Write-Host ""

Write-Host ""
Write-Host "╔═══════════════════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║              Troubleshooting                              ║" -ForegroundColor Cyan
Write-Host "╚═══════════════════════════════════════════════════════════╝" -ForegroundColor Cyan
Write-Host ""
Write-Host "Issue: 'flutter not found'"
Write-Host "  → Restart PowerShell after adding Flutter to PATH"
Write-Host "  → Or use full path to flutter.exe"
Write-Host ""
Write-Host "Issue: 'Build failed' (Gradle error)"
Write-Host "  → Run: flutter clean && flutter pub get"
Write-Host "  → Then retry build"
Write-Host ""
Write-Host "Issue: 'APK size too large'"
Write-Host "  → Remove debug symbols: flutter build apk --release --split-debug-info=info"
Write-Host ""
Write-Host "Issue: 'Sound files not found'"
Write-Host "  → Add .wav files to assets\sounds\"
Write-Host "  → Run: flutter clean && flutter pub get"
Write-Host ""

Write-Host ""
Write-Check "Setup checklist verification complete!"
Write-Host ""
Write-Host "For more details, see:"
Write-Host "  • BUILD_GUIDE.md"
Write-Host "  • OPTIMIZATION.md"
Write-Host "  • README.md"
Write-Host ""
