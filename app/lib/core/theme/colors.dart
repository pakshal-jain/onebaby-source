import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {

  static const Color primary = Color(0xFF3A2A24);

  static const Color accent2 = Color(0xFFB8744B);

  static const Color bgLight = Color(0xFFF5EEE6);
  static const Color bgAlt = Color(0xFFFBF7F2);

  static const Color surfaceLight = Color(0xFFFCFAF8);
  static const Color surfaceAlt = Color(0xFFFBF7F2);
  static const Color cardSoft = Color(0xFFFFF9F3);

  static const Color textLight = Color(0xFF3A2A24);
  static const Color textSoft = Color(0xFF7A726A);
  static const Color textSecondaryLight = Color(0xFF8E857D);

  static const Color borderLight = Color(0xFFE9DED1);
  static const Color hairline = Color(0xFFEEE6DE);

  static const Color accent = Color(0xFFD5B28E);
  static const Color accentDeep = Color(0xFFC9A27A);
  static const Color accentSoft = Color(0xFFF6EDE5);

  static const Color success = Color(0xFF5DA94D);
  static const Color danger = Color(0xFFE53935);
  static const Color warn = Color(0xFFF2B529);
  static const Color info = Color(0xFF7D92A9);

  static const Color bgDark = Color(0xFF171310);
  static const Color bgDarkAlt = Color(0xFF221B16);

  static const Color surfaceDark = Color(0xFF2B231E);
  static const Color surfaceDarkAlt = Color(0xFF352C26);

  static const Color textDark = Color(0xFFF6EEE8);
  static const Color textSecondaryDark = Color(0xFFCBB8AA);

  static const Color borderDark = Color(0xFF45372D);

  static const Color primaryDark = Color(0xFFE0A66D);

  static const Color secondary = accent2;
  static const Color tertiary = success;

  static const Color gradientStart = bgLight;
  static const Color gradientEnd = bgAlt;

  static const Color lavender = Color(0xFFE8DFF0);
  static const Color mint = Color(0xFFDCE7D2);
  static const Color peach = Color(0xFFF4DCC7);
  static const Color lemon = Color(0xFFF5E7C6);
  static const Color sky = Color(0xFFDCE7F2);
  static const Color pink = Color(0xFFF1DCE3);
}
class AppTheme {

  static ThemeData light() {
    final basePoppins = GoogleFonts.poppinsTextTheme();
    return ThemeData(
      useMaterial3: true,

      textTheme: basePoppins.apply(
        bodyColor: AppColors.textLight,
        displayColor: AppColors.textLight,
      ),
      primaryTextTheme: basePoppins.apply(
        bodyColor: AppColors.textLight,
        displayColor: AppColors.textLight,
      ),

      colorScheme: ColorScheme(
        brightness: Brightness.light,

        primary: AppColors.primary,
        onPrimary: Colors.white,

        secondary: AppColors.accent2,
        onSecondary: Colors.white,

        error: AppColors.danger,
        onError: Colors.white,

        surface: AppColors.bgLight,
        onSurface: AppColors.textLight,

        outline: AppColors.borderLight,
      ),

      scaffoldBackgroundColor: AppColors.bgLight,

      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        foregroundColor: AppColors.textLight,
        elevation: 0,
        centerTitle: true,
        scrolledUnderElevation: 0,
        titleTextStyle: GoogleFonts.poppins(
          fontSize: 20,
          fontWeight: FontWeight.w800,
          color: AppColors.textLight,
        ),
      ),

      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.surfaceLight,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 16,
        ),
        hintStyle: GoogleFonts.poppins(
          color: AppColors.textSecondaryLight,
          fontWeight: FontWeight.w500,
        ),

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide.none,
        ),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(
            color: AppColors.borderLight,
            width: 1.2,
          ),
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(
            color: AppColors.primary,
            width: 1.8,
          ),
        ),
      ),

      cardTheme: CardThemeData(
        color: AppColors.surfaceLight,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
          side: const BorderSide(
            color: AppColors.borderLight,
            width: 1.2,
          ),
        ),
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          elevation: 0,
          minimumSize: const Size(0, 58),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(100),
          ),
          textStyle: const TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w800,
            fontFamily: 'Nunito',
          ),
        ),
      ),

      listTileTheme: const ListTileThemeData(
        iconColor: AppColors.textSecondaryLight,
        textColor: AppColors.textLight,
      ),

      dividerColor: AppColors.borderLight,

      iconTheme: const IconThemeData(
        color: AppColors.textLight,
      ),

      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: AppColors.surfaceLight,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.textSecondaryLight,
        elevation: 0,
        type: BottomNavigationBarType.fixed,
      ),
    );
  }

  static ThemeData dark() {
    return ThemeData(
      useMaterial3: true,
      fontFamily: 'Nunito',

      colorScheme: ColorScheme(
        brightness: Brightness.dark,

        primary: AppColors.primaryDark,
        onPrimary: Colors.white,

        secondary: AppColors.accent2,
        onSecondary: AppColors.surfaceDark,

        error: AppColors.danger,
        onError: Colors.white,

        surface: AppColors.bgDark,
        onSurface: AppColors.textDark,

        outline: AppColors.borderDark,
      ),

      scaffoldBackgroundColor: AppColors.bgDark,

      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        foregroundColor: AppColors.textDark,
        elevation: 0,
        centerTitle: true,
        scrolledUnderElevation: 0,
        titleTextStyle: TextStyle(
          fontFamily: 'Nunito',
          fontSize: 20,
          fontWeight: FontWeight.w800,
          color: AppColors.textDark,
        ),
      ),

      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.surfaceDark,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 16,
        ),
        hintStyle: const TextStyle(
          color: AppColors.textSecondaryDark,
        ),

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide.none,
        ),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(
            color: AppColors.borderDark,
            width: 1.2,
          ),
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(
            color: AppColors.primaryDark,
            width: 1.8,
          ),
        ),
      ),

      cardTheme: CardThemeData(
        color: AppColors.surfaceDark,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
          side: const BorderSide(
            color: AppColors.borderDark,
            width: 1.2,
          ),
        ),
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryDark,
          foregroundColor: Colors.white,
          elevation: 0,
          minimumSize: const Size(0, 58),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(100),
          ),
          textStyle: const TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w800,
            fontFamily: 'Nunito',
          ),
        ),
      ),

      dividerColor: AppColors.borderDark,

      iconTheme: const IconThemeData(
        color: AppColors.textDark,
      ),

      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: AppColors.surfaceDark,
        selectedItemColor: AppColors.primaryDark,
        unselectedItemColor: AppColors.textSecondaryDark,
        elevation: 0,
        type: BottomNavigationBarType.fixed,
      ),
    );
  }
}