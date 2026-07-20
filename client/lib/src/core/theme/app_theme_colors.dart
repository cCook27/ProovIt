import 'package:flutter/material.dart';

/// Custom semantic colors that sit alongside Material's [ColorScheme].
///
/// Flutter's Material 3 widgets primarily read from [ColorScheme], but app
/// specific accents like "steel blue" and "gold" fit best in a theme
/// extension so they can still be accessed consistently from `Theme.of`.
@immutable
class AppThemeColors extends ThemeExtension<AppThemeColors> {
  const AppThemeColors({
    required this.primaryTeal,
    required this.backgroundBase,
    required this.surfaceCard,
    required this.accentSteelBlue,
    required this.accentGold,
    required this.foregroundHigh,
    required this.foregroundMuted,
    required this.borderSubtle,
  });

  /// Main brand/action color.
  ///
  /// Use for primary CTAs, section labels, checkmarks, and key emphasis.
  final Color primaryTeal;

  /// Deep app background.
  ///
  /// Use for full-screen backgrounds and the app scaffold base.
  final Color backgroundBase;

  /// Slightly lifted navy surface.
  ///
  /// Use for cards, sheets, panels, and grouped content blocks.
  final Color surfaceCard;

  /// Secondary accent for editorial callouts.
  ///
  /// Use for highlighted subheadings, contrast statements, and quote accents.
  final Color accentSteelBlue;

  /// Highlight accent for value-oriented moments.
  ///
  /// Use for pricing, minimum stake values, and standout numeric emphasis.
  final Color accentGold;

  /// High-contrast foreground text.
  ///
  /// Use for headings, body copy, icons, and primary content.
  final Color foregroundHigh;

  /// Lower-emphasis text color.
  ///
  /// Use for helper text, descriptions, metadata, and secondary labels.
  final Color foregroundMuted;

  /// Subtle divider and stroke color.
  ///
  /// Use for outlines, separators, input borders, and low-contrast framing.
  final Color borderSubtle;

  static const AppThemeColors dark = AppThemeColors(
    primaryTeal: Color(0xFF40B59C),
    backgroundBase: Color(0xFF11151D),
    surfaceCard: Color(0xFF181D25),
    accentSteelBlue: Color(0xFF3F82B5),
    accentGold: Color(0xFFD4963A),
    foregroundHigh: Color(0xFFEDF1F5),
    foregroundMuted: Color(0xFF7F8899),
    borderSubtle: Color(0xFF272D35),
  );

  @override
  AppThemeColors copyWith({
    Color? primaryTeal,
    Color? backgroundBase,
    Color? surfaceCard,
    Color? accentSteelBlue,
    Color? accentGold,
    Color? foregroundHigh,
    Color? foregroundMuted,
    Color? borderSubtle,
  }) {
    return AppThemeColors(
      primaryTeal: primaryTeal ?? this.primaryTeal,
      backgroundBase: backgroundBase ?? this.backgroundBase,
      surfaceCard: surfaceCard ?? this.surfaceCard,
      accentSteelBlue: accentSteelBlue ?? this.accentSteelBlue,
      accentGold: accentGold ?? this.accentGold,
      foregroundHigh: foregroundHigh ?? this.foregroundHigh,
      foregroundMuted: foregroundMuted ?? this.foregroundMuted,
      borderSubtle: borderSubtle ?? this.borderSubtle,
    );
  }

  @override
  AppThemeColors lerp(ThemeExtension<AppThemeColors>? other, double t) {
    if (other is! AppThemeColors) {
      return this;
    }

    return AppThemeColors(
      primaryTeal: Color.lerp(primaryTeal, other.primaryTeal, t)!,
      backgroundBase: Color.lerp(backgroundBase, other.backgroundBase, t)!,
      surfaceCard: Color.lerp(surfaceCard, other.surfaceCard, t)!,
      accentSteelBlue: Color.lerp(accentSteelBlue, other.accentSteelBlue, t)!,
      accentGold: Color.lerp(accentGold, other.accentGold, t)!,
      foregroundHigh: Color.lerp(foregroundHigh, other.foregroundHigh, t)!,
      foregroundMuted: Color.lerp(foregroundMuted, other.foregroundMuted, t)!,
      borderSubtle: Color.lerp(borderSubtle, other.borderSubtle, t)!,
    );
  }
}
