import 'package:flutter/material.dart';

/// Monochrome palette: black and white with neutral greys in between.
/// Light theme uses black as its primary colour, dark theme uses white.
class AppColors {
  AppColors._();

  static const primary = Color(0xFF000000);
  static const primaryDark = Color(0xFFFFFFFF);
  static const primaryLight = Color(0xFFF4F4F4);

  static const lightSurface = Color(0xFFFFFFFF);
  static const lightSurfaceSoft = Color(0xFFF4F4F4);
  static const lightBorder = Color(0xFFE5E5E5);
  static const lightTextPrimary = Color(0xFF000000);
  static const lightTextSecondary = Color(0xFF525252);
  static const lightTextMuted = Color(0xFFA3A3A3);

  static const darkSurface = Color(0xFF000000);
  static const darkSurfaceSoft = Color(0xFF171717);
  static const darkBorder = Color(0xFF2A2A2A);
  static const darkTextPrimary = Color(0xFFFFFFFF);
  static const darkTextSecondary = Color(0xFFA3A3A3);
  static const darkTextMuted = Color(0xFF737373);

  // Status colours are only used by snackbars and error text.
  static const success = Color(0xFF34D399);
  static const successDark = Color(0xFF059669);
  static const lightSuccessSoft = Color(0xFFF4F4F4);
  static const darkSuccessSoft = Color(0xFF171717);
  static const error = Color(0xFFEF4444);
  static const errorDark = Color(0xFFF87171);
  static const warning = Color(0xFFFACC15);
  static const warningDark = Color(0xFFCA8A04);
  static const info = Color(0xFFD4D4D4);
  static const infoDark = Color(0xFFA3A3A3);
}
