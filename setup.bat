@echo off
REM SweetCrush Complete Setup Script for Windows

setlocal enabledelayedexpansion

echo ===============================================================
echo   SweetCrush Game - Complete Setup for Windows
echo ===============================================================
echo.

REM Check for Flutter
echo Checking Flutter installation...
flutter --version >nul 2>&1
if errorlevel 1 (
    echo ERROR: Flutter not found
    echo Install from: https://flutter.dev/docs/get-started/install/windows
    pause
    exit /b 1
)
flutter --version
echo OK
echo.

REM Check for Java
echo Checking Java installation...
java -version >nul 2>&1
if errorlevel 1 (
    echo ERROR: Java not found
    echo Install JDK 11 or higher
    pause
    exit /b 1
)
echo OK
echo.

REM Get dependencies
echo Fetching Flutter dependencies...
call flutter pub get
if errorlevel 1 (
    echo ERROR: Failed to fetch dependencies
    pause
    exit /b 1
)
echo OK
echo.

REM Check for keystore
echo Checking for signing keystore...
if not exist "%USERPROFILE%\.android\sweetcrush-key.jks" (
    echo.
    echo WARNING: No signing keystore found
    echo To build a signed APK, generate a keystore:
    echo.
    echo   keytool -genkey -v -keystore %USERPROFILE%\.android\sweetcrush-key.jks ^
    echo     -keyalg RSA -keysize 2048 -validity 10000 ^
    echo     -alias sweetcrush-key
    echo.
) else (
    echo OK - Keystore found
)
echo.

REM Check for key.properties
if not exist android\key.properties (
    echo WARNING: No key.properties file found
    echo Create android\key.properties with:
    echo.
    echo   storePassword=YOUR_KEYSTORE_PASSWORD
    echo   keyPassword=YOUR_KEY_PASSWORD
    echo   keyAlias=sweetcrush-key
    echo   storeFile=%USERPROFILE%\.android\sweetcrush-key.jks
    echo.
) else (
    echo OK - key.properties found
)
echo.

REM Test build
echo Testing debug build...
call flutter build apk --debug
if errorlevel 1 (
    echo WARNING: Debug build failed
    echo Run "flutter doctor" for more info
) else (
    echo OK - Debug build successful
    echo.
    dir build\app\outputs\flutter-apk\app-debug.apk
    echo.
)
echo.

echo ===============================================================
echo              Setup Complete!
echo ===============================================================
echo.
echo Next steps:
echo.
echo 1. Add sound files to assets\sounds\
echo    - match.wav, combo.wav, level_complete.wav, etc.
echo.
echo 2. Add Fredoka font to assets\fonts\
echo    - Fredoka-Regular.ttf, Fredoka-Bold.ttf, etc.
echo.
echo 3. Build signed APK:
echo    build.bat release apk
echo.
echo 4. Install on device:
echo    adb install -r build\app\outputs\flutter-apk\app-release.apk
echo.
echo For detailed instructions, see: BUILD_GUIDE.md
echo.
pause
