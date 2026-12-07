import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import 'app_typography.dart';

class AppTheme {
  static ThemeData get light {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      fontFamily: AppTypography.sansFontFamily,
      primaryColor: AppColors.emerald,
      scaffoldBackgroundColor: AppColors.background,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.emerald,
        primary: AppColors.emerald,
        brightness: Brightness.light,
      ),
      cardTheme: const CardThemeData(
        color: AppColors.cardBackground,
        elevation: 2,
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: AppColors.selectorBg,
        surfaceTintColor: Colors.transparent,
        barrierColor: Colors.black.withValues(alpha: .5),
        titleTextStyle: const TextStyle(
          color: AppColors.ink,
          fontSize: 20,
          fontWeight: FontWeight.w800,
        ),
        contentTextStyle: const TextStyle(
          color: AppColors.ink,
          fontSize: 14,
          fontWeight: FontWeight.w500,
          height: 1.4,
        ),
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: AppColors.selectorBg,
        modalBackgroundColor: AppColors.selectorBg,
        surfaceTintColor: Colors.transparent,
        dragHandleColor: AppColors.secondaryText,
      ),
      textTheme: AppTypography.sansTextTheme(Brightness.light),
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.white,
        foregroundColor: AppColors.ink,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: AppTypography.displayIslamic(
          color: AppColors.ink,
          size: 22,
        ),
      ),
    );
  }

  static ThemeData get dark {
    final background = AppColors.darkBackground;
    final surface = AppColors.darkSurface;
    final text = AppColors.darkText;

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      fontFamily: AppTypography.sansFontFamily,
      primaryColor: AppColors.emerald,
      scaffoldBackgroundColor: background,
      // fromSeed derives a dark onPrimary/onSurfaceVariant in dark mode, which
      // made button labels and field labels sink into the background.
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.emerald,
        primary: AppColors.emerald,
        onPrimary: Colors.white,
        brightness: Brightness.dark,
        surface: surface,
        onSurface: text,
        onSurfaceVariant: AppColors.darkSecondaryText,
        outline: Colors.white.withValues(alpha: .5),
      ),
      cardTheme: CardThemeData(color: surface, elevation: 2),
      dialogTheme: DialogThemeData(
        backgroundColor: AppColors.darkCard,
        surfaceTintColor: Colors.transparent,
        barrierColor: Colors.black.withValues(alpha: .62),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(28),
          side: BorderSide(color: AppColors.softGold.withValues(alpha: .35)),
        ),
        titleTextStyle: TextStyle(
          color: text,
          fontSize: 20,
          fontWeight: FontWeight.w800,
        ),
        contentTextStyle: TextStyle(
          color: text,
          fontSize: 14,
          fontWeight: FontWeight.w500,
          height: 1.4,
        ),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: AppColors.darkCard,
        modalBackgroundColor: AppColors.darkCard,
        modalBarrierColor: Colors.black.withValues(alpha: .55),
        surfaceTintColor: Colors.transparent,
        dragHandleColor: AppColors.softGold.withValues(alpha: .7),
        // No outline: several sheets draw their own background on a
        // transparent sheet, and a themed border would trace an empty box.
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
      ),
      // Gold actions on dark green, as in the custom dialogs.
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.softGold,
          foregroundColor: AppColors.darkBackground,
          disabledBackgroundColor: Colors.white.withValues(alpha: .14),
          disabledForegroundColor: Colors.white.withValues(alpha: .5),
          textStyle: const TextStyle(fontWeight: FontWeight.w800),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.softGold,
          textStyle: const TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      // The skin's accent, not its primary: several skins have a deep
      // primary (navy, plum, wine) that sinks into the dark background.
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.softGold,
          side: BorderSide(color: AppColors.softGold.withValues(alpha: .6)),
          textStyle: const TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      textTheme: AppTypography.sansTextTheme(
        Brightness.dark,
      ).apply(bodyColor: text, displayColor: text),
      appBarTheme: AppBarTheme(
        backgroundColor: surface,
        foregroundColor: text,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: AppTypography.displayIslamic(color: text, size: 22),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white.withValues(alpha: .08),
        labelStyle: TextStyle(color: AppColors.darkSecondaryText),
        floatingLabelStyle: TextStyle(color: AppColors.softGold),
        hintStyle: TextStyle(color: Colors.white.withValues(alpha: .5)),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: Colors.white.withValues(alpha: .35)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: Colors.white.withValues(alpha: .35)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: AppColors.softGold, width: 1.6),
        ),
      ),
    );
  }
}
