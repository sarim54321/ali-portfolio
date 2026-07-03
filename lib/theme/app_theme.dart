import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'app_text.dart';

class AppTheme {
  AppTheme._();

  static ThemeData get dark {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.bgPrimary,
      fontFamily: AppText.body().fontFamily,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.accent,
        secondary: AppColors.indigo,
        surface: AppColors.bgCard,
      ),
      splashFactory: NoSplash.splashFactory,
      highlightColor: Colors.transparent,
      hoverColor: Colors.transparent,
      dividerColor: AppColors.border,
      textSelectionTheme: const TextSelectionThemeData(
        cursorColor: AppColors.accent,
        selectionColor: AppColors.accent,
      ),
      visualDensity: VisualDensity.adaptivePlatformDensity,
    );
  }
}

/// Responsive breakpoints used throughout the app.
class Responsive {
  Responsive._();

  static const double mobile = 640;
  static const double tablet = 1000;
  static const double desktop = 1280;

  static bool isMobile(BuildContext c) => MediaQuery.of(c).size.width < mobile;
  static bool isTablet(BuildContext c) =>
      MediaQuery.of(c).size.width >= mobile &&
      MediaQuery.of(c).size.width < tablet;
  static bool isDesktop(BuildContext c) =>
      MediaQuery.of(c).size.width >= tablet;

  /// Max content width with side gutters, centered.
  static double contentWidth(BuildContext c) {
    final w = MediaQuery.of(c).size.width;
    if (w > desktop) return desktop;
    return w;
  }

  static EdgeInsets pagePadding(BuildContext c) {
    final w = MediaQuery.of(c).size.width;
    if (w < mobile) return const EdgeInsets.symmetric(horizontal: 20);
    if (w < tablet) return const EdgeInsets.symmetric(horizontal: 40);
    return const EdgeInsets.symmetric(horizontal: 64);
  }

  static int projectGridColumns(BuildContext c) {
    final w = MediaQuery.of(c).size.width;
    if (w < mobile) return 1;
    if (w < tablet) return 2;
    return 3;
  }
}
