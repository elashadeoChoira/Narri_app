// GetMaterialApp uses Flutter's ThemeData from package:flutter/material.dart.
// ignore_for_file: deprecated_member_use, migrate_design_widgets
import 'package:flutter/material.dart';
import 'package:my_new_app/core/theme/naari_colors.dart';

/// Border radius tokens for naari v1.
abstract final class NaariRadii {
  static const double pill = 999;
  static const double sheet = 16;
  static const double card = 10;
  static const double artTile = 8;
  static const double field = 6;
  static const double bar = 4;

  static BorderRadius get pillRadius => BorderRadius.circular(pill);
  static BorderRadius get cardRadius => BorderRadius.circular(card);
  static BorderRadius get fieldRadius => BorderRadius.circular(field);
  static BorderRadius get artTileRadius => BorderRadius.circular(artTile);
  static const BorderRadius sheetTopRadius = BorderRadius.vertical(
    top: Radius.circular(sheet),
  );
}

/// Spacing & elevation tokens for naari v1 (4-pt base).
abstract final class NaariSpacing {
  static const double s4 = 4;
  static const double s8 = 8;
  static const double s10 = 10;
  static const double s12 = 12;
  static const double s14 = 14;
  static const double s16 = 16;
  static const double s20 = 20;
  static const double s24 = 24;
  static const double s32 = 32;
  static const double s48 = 48;

  static const EdgeInsets screenPadding = EdgeInsets.symmetric(horizontal: s24);

  static const List<BoxShadow> cardShadow = [
    BoxShadow(color: Color(0x14171310), offset: Offset(0, 2), blurRadius: 6),
  ];

  static const List<BoxShadow> bannerShadow = [
    BoxShadow(
      color: Color(0x33171310),
      offset: Offset(0, 20),
      blurRadius: 44,
      spreadRadius: -14,
    ),
  ];

  static const List<BoxShadow> focusRingShadow = [
    BoxShadow(color: Color(0x47023C8F), spreadRadius: 3),
  ];
}

/// Motion timing and curve tokens (no springs, no bounce).
abstract final class NaariMotion {
  static const Curve ease = Cubic(0.2, 0.7, 0.2, 1);
  static const Duration fast = Duration(milliseconds: 160);
  static const Duration sheet = Duration(milliseconds: 240);
  static const Duration hero = Duration(milliseconds: 720);
  static const double pressScale = 0.98;
}

/// Complete Material ThemeData configured with naari design tokens.
abstract final class NaariTheme {
  static ThemeData get light {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: NaariColors.cream,
      colorScheme: const ColorScheme.light(
        primary: NaariColors.crimson,
        onPrimary: NaariColors.creamText,
        secondary: NaariColors.blue,
        onSecondary: NaariColors.creamText,
        surface: NaariColors.cream,
        onSurface: NaariColors.ink1,
        outline: NaariColors.line1,
        error: NaariColors.crimson,
      ),
      dividerColor: NaariColors.line1,
      splashFactory: NoSplash.splashFactory,
    );
  }
}
