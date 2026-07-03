import 'package:flutter/material.dart';

/// Design tokens — "deploy log" dark theme.
/// A developer-portfolio palette: deep navy/charcoal base, a single
/// mint-teal signature accent (used for the "live build" motif),
/// and an indigo secondary used sparingly for gradients/highlights.
class AppColors {
  AppColors._();

  static const bgPrimary = Color(0xFF0A0E17);
  static const bgSecondary = Color(0xFF0F1525);
  static const bgCard = Color(0xFF131B2D);
  static const bgElevated = Color(0xFF1B2438);

  static const border = Color(0xFF222C44);
  static const borderSoft = Color(0xFF1A2335);

  static const accent = Color(0xFF5EEAD4); // mint / signature
  static const accentDim = Color(0xFF2DD4BF);
  static const indigo = Color(0xFF818CF8); // secondary highlight

  static const textPrimary = Color(0xFFEDEFF7);
  static const textSecondary = Color(0xFF9AA3BC);
  static const textMuted = Color(0xFF5C6584);

  static const live = Color(0xFF34D399);
  static const inProgress = Color(0xFFFBBF24);
  static const concept = Color(0xFF818CF8);

  static const gradientStart = Color(0xFF5EEAD4);
  static const gradientEnd = Color(0xFF818CF8);
}
