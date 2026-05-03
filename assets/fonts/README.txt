import 'package:google_fonts/google_fonts.dart';

class GoogleFonts {
  static TextTheme fredokaTextTheme(TextTheme base) {
    return base.apply(
      fontFamily: 'Fredoka',
    );
  }
}

// To use Google Fonts Fredoka locally:
// 1. Download from https://fonts.google.com/specimen/Fredoka
// 2. Extract files to assets/fonts/
// 3. The font files included:
//    - Fredoka-Regular.ttf
//    - Fredoka-Bold.ttf
//    - Fredoka-SemiBold.ttf
//    - Fredoka-Light.ttf
//    - Fredoka-Medium.ttf
