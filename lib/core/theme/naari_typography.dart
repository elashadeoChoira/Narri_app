import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/core/theme/naari_colors.dart';

/// Typography roles and scales for naari v1.
abstract final class NaariTypography {
  static TextStyle display({
    double size = 40,
    FontWeight weight = FontWeight.w800,
    Color color = NaariColors.ink1,
    double height = 0.96,
    double letterSpacing = -0.03,
  }) {
    return GoogleFonts.figtree(
      fontSize: size,
      fontWeight: weight,
      color: color,
      height: height,
      letterSpacing: size * letterSpacing,
    );
  }

  static TextStyle cardTitle({
    double size = 18,
    FontWeight weight = FontWeight.w700,
    Color color = NaariColors.ink1,
    double height = 1.2,
    double letterSpacing = -0.015,
  }) {
    return GoogleFonts.figtree(
      fontSize: size,
      fontWeight: weight,
      color: color,
      height: height,
      letterSpacing: size * letterSpacing,
    );
  }

  static TextStyle uiLabel({
    double size = 15,
    FontWeight weight = FontWeight.w700,
    Color color = NaariColors.ink1,
    double height = 1.2,
  }) {
    return GoogleFonts.figtree(
      fontSize: size,
      fontWeight: weight,
      color: color,
      height: height,
    );
  }

  static TextStyle eyebrow({
    double size = 11,
    Color color = NaariColors.crimson,
    double letterSpacingEm = 0.16,
  }) {
    return GoogleFonts.figtree(
      fontSize: size,
      fontWeight: FontWeight.w700,
      color: color,
      letterSpacing: size * letterSpacingEm,
      height: 1.2,
    );
  }

  static TextStyle body({
    double size = 15,
    FontWeight weight = FontWeight.w400,
    Color color = NaariColors.ink2,
    double height = 1.5,
  }) {
    return GoogleFonts.manrope(
      fontSize: size,
      fontWeight: weight,
      color: color,
      height: height,
    );
  }

  static TextStyle mono({
    double size = 12,
    FontWeight weight = FontWeight.w400,
    Color color = NaariColors.ink3,
    double height = 1.35,
    double letterSpacing = 0,
  }) {
    return GoogleFonts.ibmPlexMono(
      fontSize: size,
      fontWeight: weight,
      color: color,
      height: height,
      letterSpacing: letterSpacing,
    );
  }
}
