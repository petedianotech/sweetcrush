@echo off
REM SweetCrush Build Script for Windows
REM Usage: build.bat [debug|release] [apk|appbundle]

setlocal enabledelayedexpansion

set BUILD_TYPE=%1
set OUTPUT_FORMAT=%2

if "%BUILD_TYPE%"=="" set BUILD_TYPE=release
if "%OUTPUT_FORMAT%"=="" set OUTPUT_FORMAT=apk

echo ==============================================================
echo  SweetCrush Game - Build Script
echo  Build Type: %BUILD_TYPE%
echo  Output: %OUTPUT_FORMAT%
echo ==============================================================
echo.

REM Check Flutter
echo Checking Flutter installation...
flutter --version
if errorlevel 1 (
    echo ERROR: Flutter not found
    pause
    exit /b 1
)
echo.

REM Get dependencies
echo Fetching dependencies...
flutter pub get
if errorlevel 1 (
    echo ERROR: Failed to fetch dependencies
    pause
    exit /b 1
)
echo.

REM Clean
echo Cleaning previous builds...
flutter clean
echo.

REM Build
if "%OUTPUT_FORMAT%"=="appbundle" (
    echo Building App Bundle (%BUILD_TYPE%)...
    flutter build appbundle --%BUILD_TYPE%
    set OUTPUT_PATH=build\app\outputs\bundle\%BUILD_TYPE%\app-%BUILD_TYPE%.aab
) else (
    echo Building APK (%BUILD_TYPE%)...
    flutter build apk --%BUILD_TYPE%
    set OUTPUT_PATH=build\app\outputs\flutter-apk\app-%BUILD_TYPE%.apk
)

echo.
if exist "%OUTPUT_PATH%" (
    echo Build completed successfully!
    echo.
    echo Output: %OUTPUT_PATH%
    echo.
    
    if "%OUTPUT_FORMAT%"=="apk" (
        if "%BUILD_TYPE%"=="release" (
            echo To install on device:
            echo   adb install -r %OUTPUT_PATH%
        )
    )
) else (
    echo ERROR: Build failed - output file not found
    pause
    exit /b 1
)

echo.
echo Build process complete!
pause
