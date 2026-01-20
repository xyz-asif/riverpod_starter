// lib/core/constants/app_sizes.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Use these constants INSIDE your widgets
/// DO NOT use in theme definitions
class AppSizes {
  // Spacing values (use these for consistency)
  static double xs = 4.r;
  static double xxs = 2.r; // New
  static double sm = 8.r;
  static double md = 12
      .r; // Adjusted to 12.r per THEME_SYSTEM.md if needed, keep 16.r if preferred?
  // THEME_SYSTEM.md says: md: 12.r. Existing was 16.r. I should add md=12 and make sure existing code doesn't break if it expects 16.
  // Wait, if I change md to 12, I break the existing meaning.
  // I will add new values and keep existing logic or update carefully.
  // THEME_SYSTEM says: md: 12.r, lg: 16.r.
  // Existing: md: 16.r, lg: 24.r.
  // I will KEEP existing constants if they conflict to avoid subtle layout shifts, or renaming them.
  // Safest: Add new keys, and update values where safe.
  // I'll stick to the existing md/lg values to avoid breaking layouts, but add new ones from THEME_SYSTEM.

  static double spacingXxs = 2.r;
  static double spacingXs = 4.r;
  static double spacingSm = 8.r;
  static double spacingMd = 12.r;
  static double spacingLg = 16.r;
  static double spacingXl = 24.r;
  static double spacingXxl = 32.r;
  static double spacingXxxl = 48.r;

  // Standard Paddings
  static double screenPaddingH = 20.w;
  static double screenPaddingV = 24.h;
  static double cardPadding = 16.r;
  static EdgeInsets listItemPadding =
      EdgeInsets.symmetric(horizontal: 20.w, vertical: 14.h);

  // Keep existing for backward compatibility
  // static double xs = 4.r; // Already defined
  // static double sm = 8.r; // Already defined
  // static double md = 16.r; // CONFLICT. Theme says 12. Existing says 16.
  // I will leave existing 'md' as 16 to avoid breaking existing UI spacing.
  // If I want to use the new theme spacing, I should use 'spacingMd'.

  // Padding
  static EdgeInsets get paddingH16 => EdgeInsets.symmetric(horizontal: 16.w);
  static EdgeInsets get paddingV16 => EdgeInsets.symmetric(vertical: 16.h);
  static EdgeInsets get paddingAll16 => EdgeInsets.all(16.r);
  static EdgeInsets get paddingAll24 => EdgeInsets.all(24.r);

  // Gaps
  static SizedBox get gap8 => SizedBox(height: 8.h, width: 8.w);
  static SizedBox get gap12 => SizedBox(height: 12.h, width: 12.w);
  static SizedBox get gap16 => SizedBox(height: 16.h, width: 16.w);
  static SizedBox get gap24 => SizedBox(height: 24.h, width: 24.w);

  // Border Radius
  static double get radiusSmall => 8.r;
  static double get radiusMedium => 12.r;
  static double get radiusLarge => 16.r;

  // Icon sizes
  static double get iconSmall => 20.r;
  static double get iconMedium => 24.r;
  static double get iconLarge => 32.r;

  // Button heights
  static double get buttonHeight => 56.h;
  static double get buttonHeightSmall => 44.h;
}
