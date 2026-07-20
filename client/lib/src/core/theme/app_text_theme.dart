import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Shared typography scale for the app.
///
/// Per the design direction:
/// - Space Grotesk handles display and heading roles.
/// - Plus Jakarta Sans handles body, labels, and UI copy.
///
/// Sizes are declared explicitly so we are not relying on framework defaults
/// once feature development begins.
final class AppTextTheme {
  const AppTextTheme._();

  static TextTheme build(Color foregroundHigh, Color foregroundMuted) {
    return TextTheme(
      // Display styles: hero moments, splash headings, major marketing copy.
      displayLarge: GoogleFonts.spaceGrotesk(
        fontSize: 57,
        fontWeight: FontWeight.w700,
        height: 1.05,
        letterSpacing: -1.2,
        color: foregroundHigh,
      ),
      displayMedium: GoogleFonts.spaceGrotesk(
        fontSize: 45,
        fontWeight: FontWeight.w700,
        height: 1.08,
        letterSpacing: -0.8,
        color: foregroundHigh,
      ),
      displaySmall: GoogleFonts.spaceGrotesk(
        fontSize: 36,
        fontWeight: FontWeight.w700,
        height: 1.1,
        letterSpacing: -0.4,
        color: foregroundHigh,
      ),

      // Headline styles: page titles, section headings, feature callouts.
      headlineLarge: GoogleFonts.spaceGrotesk(
        fontSize: 32,
        fontWeight: FontWeight.w700,
        height: 1.15,
        color: foregroundHigh,
      ),
      headlineMedium: GoogleFonts.spaceGrotesk(
        fontSize: 28,
        fontWeight: FontWeight.w600,
        height: 1.15,
        color: foregroundHigh,
      ),
      headlineSmall: GoogleFonts.spaceGrotesk(
        fontSize: 24,
        fontWeight: FontWeight.w600,
        height: 1.2,
        color: foregroundHigh,
      ),

      // Title styles: card titles, dialog titles, and strong UI headings.
      titleLarge: GoogleFonts.spaceGrotesk(
        fontSize: 22,
        fontWeight: FontWeight.w600,
        height: 1.2,
        color: foregroundHigh,
      ),
      titleMedium: GoogleFonts.spaceGrotesk(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        height: 1.25,
        color: foregroundHigh,
      ),
      titleSmall: GoogleFonts.spaceGrotesk(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        height: 1.25,
        color: foregroundHigh,
      ),

      // Body styles: primary reading content and general UI text.
      bodyLarge: GoogleFonts.plusJakartaSans(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        height: 1.5,
        color: foregroundHigh,
      ),
      bodyMedium: GoogleFonts.plusJakartaSans(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        height: 1.5,
        color: foregroundHigh,
      ),
      bodySmall: GoogleFonts.plusJakartaSans(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        height: 1.45,
        color: foregroundMuted,
      ),

      // Label styles: buttons, chips, tabs, form labels, and small metadata.
      labelLarge: GoogleFonts.plusJakartaSans(
        fontSize: 14,
        fontWeight: FontWeight.w700,
        height: 1.2,
        letterSpacing: 0.1,
        color: foregroundHigh,
      ),
      labelMedium: GoogleFonts.plusJakartaSans(
        fontSize: 12,
        fontWeight: FontWeight.w700,
        height: 1.2,
        letterSpacing: 0.2,
        color: foregroundMuted,
      ),
      labelSmall: GoogleFonts.plusJakartaSans(
        fontSize: 11,
        fontWeight: FontWeight.w600,
        height: 1.2,
        letterSpacing: 0.2,
        color: foregroundMuted,
      ),
    );
  }
}
