import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pod/core/theme/app_colors.dart';

class AppTypography {
  const AppTypography._();

  static const String fontFamily = 'Cera Pro';
  static const List<String> fallbackFonts = [
    'SF Pro Display',
    'Roboto',
    'sans-serif'
  ];

  // ===========================================================================
  // DISPLAY
  // ===========================================================================
  static TextStyle get displayLarge => TextStyle(
        fontFamily: fontFamily,
        fontFamilyFallback: fallbackFonts,
        fontSize: 48.sp,
        fontWeight: FontWeight.bold, // 700
        letterSpacing: -1.5,
        color: AppColors.textPrimary,
      );

  static TextStyle get displayMedium => TextStyle(
        fontFamily: fontFamily,
        fontFamilyFallback: fallbackFonts,
        fontSize: 36.sp,
        fontWeight: FontWeight.bold, // 700
        letterSpacing: -1.0,
        color: AppColors.textPrimary,
      );

  static TextStyle get displaySmall => TextStyle(
        fontFamily: fontFamily,
        fontFamilyFallback: fallbackFonts,
        fontSize: 32.sp,
        fontWeight: FontWeight.w600, // 600
        letterSpacing: -0.5,
        color: AppColors.textPrimary,
      );

  // ===========================================================================
  // HEADLINE
  // ===========================================================================
  static TextStyle get headlineLarge => TextStyle(
        fontFamily: fontFamily,
        fontFamilyFallback: fallbackFonts,
        fontSize: 28.sp,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.5,
        color: AppColors.textPrimary,
      );

  static TextStyle get headlineMedium => TextStyle(
        fontFamily: fontFamily,
        fontFamilyFallback: fallbackFonts,
        fontSize: 24.sp,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.25,
        color: AppColors.textPrimary,
      );

  static TextStyle get headlineSmall => TextStyle(
        fontFamily: fontFamily,
        fontFamilyFallback: fallbackFonts,
        fontSize: 20.sp,
        fontWeight: FontWeight.w600,
        letterSpacing: 0,
        color: AppColors.textPrimary,
      );

  // ===========================================================================
  // TITLE
  // ===========================================================================
  static TextStyle get titleLarge => TextStyle(
        fontFamily: fontFamily,
        fontFamilyFallback: fallbackFonts,
        fontSize: 18.sp,
        fontWeight: FontWeight.w600,
        letterSpacing: 0,
        color: AppColors.textPrimary,
      );

  static TextStyle get titleMedium => TextStyle(
        fontFamily: fontFamily,
        fontFamilyFallback: fallbackFonts,
        fontSize: 16.sp,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.1,
        color: AppColors.textPrimary,
      );

  static TextStyle get titleSmall => TextStyle(
        fontFamily: fontFamily,
        fontFamilyFallback: fallbackFonts,
        fontSize: 14.sp,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.1,
        color: AppColors.textPrimary,
      );

  // ===========================================================================
  // BODY
  // ===========================================================================
  static TextStyle get bodyLarge => TextStyle(
        fontFamily: fontFamily,
        fontFamilyFallback: fallbackFonts,
        fontSize: 16.sp,
        fontWeight: FontWeight.normal, // 400
        letterSpacing: 0.25,
        height: 1.5,
        color: AppColors.textSecondary,
      );

  static TextStyle get bodyMedium => TextStyle(
        fontFamily: fontFamily,
        fontFamilyFallback: fallbackFonts,
        fontSize: 14.sp,
        fontWeight: FontWeight.normal, // 400
        letterSpacing: 0.2,
        height: 1.5,
        color: AppColors.textSecondary,
      );

  static TextStyle get bodySmall => TextStyle(
        fontFamily: fontFamily,
        fontFamilyFallback: fallbackFonts,
        fontSize: 12.sp,
        fontWeight: FontWeight.normal, // 400
        letterSpacing: 0.2,
        height: 1.4,
        color: AppColors.textSecondary,
      );

  // ===========================================================================
  // LABEL
  // ===========================================================================
  static TextStyle get labelLarge => TextStyle(
        fontFamily: fontFamily,
        fontFamilyFallback: fallbackFonts,
        fontSize: 16.sp,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.5,
        color: AppColors.textPrimary,
      );

  static TextStyle get labelMedium => TextStyle(
        fontFamily: fontFamily,
        fontFamilyFallback: fallbackFonts,
        fontSize: 14.sp,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.5,
        color: AppColors.textPrimary,
      );

  static TextStyle get labelSmall => TextStyle(
        fontFamily: fontFamily,
        fontFamilyFallback: fallbackFonts,
        fontSize: 12.sp,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.5,
        color: AppColors.textPrimary,
      );

  // ===========================================================================
  // CAPTION
  // ===========================================================================
  static TextStyle get caption => TextStyle(
        fontFamily: fontFamily,
        fontFamilyFallback: fallbackFonts,
        fontSize: 12.sp,
        fontWeight: FontWeight.normal,
        letterSpacing: 0.3,
        color: AppColors.textTertiary,
      );

  static TextStyle get captionSmall => TextStyle(
        fontFamily: fontFamily,
        fontFamilyFallback: fallbackFonts,
        fontSize: 10.sp,
        fontWeight: FontWeight.normal,
        letterSpacing: 0.3,
        color: AppColors.textTertiary,
      );
}
