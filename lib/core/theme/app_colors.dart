import 'package:flutter/material.dart';

class AppColors {
  // Private constructor
  const AppColors._();

  // ===========================================================================
  // DARK THEME (Default)
  // ===========================================================================
  static const Color _backgroundDark = Color(0xFF050505); // True black for OLED
  static const Color _surface1Dark = Color(0xFF0A0A0A); // Lowest elevation
  static const Color _surface2Dark = Color(0xFF121212); // Elevated
  static const Color _surface3Dark = Color(0xFF1A1A1A); // Highest elevation
  static const Color _surfaceHoverDark = Color(0xFF252525);

  static const Color _textPrimaryDark = Color(0xFFFFFFFF);
  static const Color _textSecondaryDark = Color(0xFFA1A1AA);
  static const Color _textTertiaryDark = Color(0xFF71717A);
  static const Color _textInverseDark = Color(0xFF050505);

  static const Color _borderDark = Color(0xFF27272A);
  static const Color _borderLightDark = Color(0xFF3F3F46);
  static const Color _dividerDark = Color(0xFF18181B);

  // ===========================================================================
  // LIGHT THEME
  // ===========================================================================
  static const Color _backgroundLight = Color(0xFFFFFFFF);
  static const Color _surface1Light = Color(0xFFF9FAFB);
  static const Color _surface2Light = Color(0xFFF3F4F6);
  static const Color _surface3Light = Color(0xFFE5E7EB);
  static const Color _surfaceHoverLight = Color(0xFFD1D5DB);

  static const Color _textPrimaryLight = Color(0xFF111827);
  static const Color _textSecondaryLight = Color(0xFF4B5563);
  static const Color _textTertiaryLight = Color(0xFF9CA3AF);
  static const Color _textInverseLight = Color(0xFFFFFFFF);

  static const Color _borderLight = Color(0xFFE5E7EB);
  static const Color _borderLightLight = Color(0xFFD1D5DB);
  static const Color _dividerLight = Color(0xFFF3F4F6);

  // ===========================================================================
  // BRAND COLORS (Unified)
  // ===========================================================================
  static const Color primary = Color(0xFF8B5CF6); // Purple
  static const Color primaryHover = Color(0xFF7C3AED); // Darker purple

  static const Color gradientStart = Color(0xFF8B5CF6);
  static const Color gradientMiddle = Color(0xFFA855F7);
  static const Color gradientEnd = Color(0xFFEC4899);

  // ===========================================================================
  // SEMANTIC COLORS
  // ===========================================================================
  static const Color success = Color(0xFF22C55E);
  static const Color successSoft = Color(0x1A22C55E); // 10%

  static const Color error = Color(0xFFEF4444);
  static const Color errorSoft = Color(0x1AEF4444); // 10%

  static const Color warning = Color(0xFFF59E0B);
  static const Color warningSoft = Color(0x1AF59E0B); // 10%

  static const Color info = Color(0xFF3B82F6);
  static const Color infoSoft = Color(0x1A3B82F6); // 10%

  // ===========================================================================
  // OVERLAYS
  // ===========================================================================
  static const Color overlayDark = Color(0xB3000000); // 70% black
  static const Color overlayLightDark = Color(0x80000000); // 50% black

  static const Color overlayLight = Color(0x4D000000); // 30% black
  static const Color overlayLightLight = Color(0x26000000); // 15% black

  // ===========================================================================
  // STATE MANAGEMENT
  // ===========================================================================
  /// This must be updated by the ThemeController when theme changes
  static bool isDarkMode = true;

  // ===========================================================================
  // DYNAMIC GETTERS
  // ===========================================================================

  static Color get background =>
      isDarkMode ? _backgroundDark : _backgroundLight;
  static Color get surface1 => isDarkMode ? _surface1Dark : _surface1Light;
  static Color get surface2 => isDarkMode ? _surface2Dark : _surface2Light;
  static Color get surface3 => isDarkMode ? _surface3Dark : _surface3Light;
  static Color get surfaceHover =>
      isDarkMode ? _surfaceHoverDark : _surfaceHoverLight;

  static Color get textPrimary =>
      isDarkMode ? _textPrimaryDark : _textPrimaryLight;
  static Color get textSecondary =>
      isDarkMode ? _textSecondaryDark : _textSecondaryLight;
  static Color get textTertiary =>
      isDarkMode ? _textTertiaryDark : _textTertiaryLight;
  static Color get textInverse =>
      isDarkMode ? _textInverseDark : _textInverseLight;

  static Color get border => isDarkMode ? _borderDark : _borderLight;
  static Color get borderSubtle =>
      isDarkMode ? _borderLightDark : _borderLightLight;
  static Color get divider => isDarkMode ? _dividerDark : _dividerLight;

  static Color get overlay => isDarkMode ? overlayDark : overlayLight;
  static Color get overlaySubtle =>
      isDarkMode ? overlayLightDark : overlayLightLight;

  // Helpers to access specific palette colors if needed directly
  static Color get black => _backgroundDark;
  static Color get white => _textPrimaryDark;
}
