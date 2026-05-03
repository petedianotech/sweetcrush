# Flutter app optimization and battery saving flags

# Keep Flutter classes
-keep class io.flutter.** { *; }
-keep class com.google.android.material.** { *; }

# Remove logging in release builds
-assumenosideeffects class android.util.Log {
    public static *** d(...);
    public static *** v(...);
    public static *** i(...);
}

# Optimization flags
-optimizationpasses 5
-dontusemixedcaseclassnames
-verbose

# Audio player
-keep class com.google.android.exoplayer2.** { *; }
-dontnote com.google.android.exoplayer2.**

# Shared preferences
-keep class androidx.security.crypto.** { *; }

# SVG support
-keep class com.caverock.androidsvg.** { *; }

# Battery optimization
-keepclasseswithmembernames class * {
    native <methods>;
}

# Game performance
-keep class dart.** { *; }
-dontwarn dart.**
