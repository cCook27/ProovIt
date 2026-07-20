import 'package:flutter/material.dart';

import 'app_text_theme.dart';
import 'app_theme_colors.dart';

final class AppTheme {
  const AppTheme._();

  /// Dark app theme using the supplied ProovIt brand palette.
  ///
  /// Flutter's theming docs recommend building themes from [ColorScheme] and
  /// [TextTheme], then layering component themes on top.
  static ThemeData dark() {
    const AppThemeColors appColors = AppThemeColors.dark;

    final ColorScheme colorScheme = const ColorScheme.dark().copyWith(
      primary: appColors.primaryTeal,
      onPrimary: appColors.backgroundBase,
      secondary: appColors.accentSteelBlue,
      onSecondary: appColors.foregroundHigh,
      surface: appColors.surfaceCard,
      onSurface: appColors.foregroundHigh,
      error: const Color(0xFFEF6A6A),
      onError: appColors.backgroundBase,
      outline: appColors.borderSubtle,
      shadow: Colors.black,
      scrim: Colors.black,
    );

    final TextTheme textTheme = AppTextTheme.build(
      appColors.foregroundHigh,
      appColors.foregroundMuted,
    );

    final ThemeData baseTheme = ThemeData.from(
      colorScheme: colorScheme,
      textTheme: textTheme,
      useMaterial3: true,
    );

    return baseTheme.copyWith(
      scaffoldBackgroundColor: appColors.backgroundBase,
      canvasColor: appColors.backgroundBase,
      dividerColor: appColors.borderSubtle,
      textSelectionTheme: TextSelectionThemeData(
        cursorColor: appColors.primaryTeal,
        selectionColor: appColors.primaryTeal.withValues(alpha: 0.25),
        selectionHandleColor: appColors.primaryTeal,
      ),
      appBarTheme: AppBarTheme(
        centerTitle: false,
        backgroundColor: Colors.transparent,
        foregroundColor: appColors.foregroundHigh,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        titleTextStyle: textTheme.titleLarge,
      ),
      cardTheme: CardThemeData(
        color: appColors.surfaceCard,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
          side: BorderSide(color: appColors.borderSubtle),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: appColors.primaryTeal,
          foregroundColor: appColors.backgroundBase,
          disabledBackgroundColor: appColors.borderSubtle,
          disabledForegroundColor: appColors.foregroundMuted,
          textStyle: textTheme.labelLarge,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: appColors.foregroundHigh,
          textStyle: textTheme.labelLarge,
          side: BorderSide(color: appColors.borderSubtle),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: appColors.surfaceCard,
        hintStyle: textTheme.bodyMedium?.copyWith(
          color: appColors.foregroundMuted,
        ),
        labelStyle: textTheme.labelMedium?.copyWith(
          color: appColors.foregroundMuted,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide(color: appColors.borderSubtle),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide(color: appColors.borderSubtle),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide(color: appColors.primaryTeal, width: 1.5),
        ),
      ),
      chipTheme: baseTheme.chipTheme.copyWith(
        backgroundColor: appColors.surfaceCard,
        selectedColor: appColors.primaryTeal.withValues(alpha: 0.18),
        side: BorderSide(color: appColors.borderSubtle),
        labelStyle: textTheme.labelMedium,
      ),
      extensions: const <ThemeExtension<dynamic>>[AppThemeColors.dark],
    );
  }
}
