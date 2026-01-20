import 'package:flutter/material.dart';
import 'package:pod/core/theme/app_colors.dart';
import 'package:pod/core/theme/app_typography.dart';

class AppTheme {
  // Private constructor
  const AppTheme._();

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      fontFamily: AppTypography.fontFamily,
      fontFamilyFallback: AppTypography.fallbackFonts,
      scaffoldBackgroundColor: AppColors.background,
      primaryColor: AppColors.primary,

      // Color Scheme
      colorScheme: ColorScheme.dark(
        primary: AppColors.primary,
        secondary: AppColors.gradientEnd,
        surface: AppColors.surface1,
        // Using dynamic getters here might be tricky if they depend on static state that assumes current theme.
        // However, since we are DEFINING the dark theme, we can use the specific dark colors from AppColors
        // if we exposd them, or just use the static getters assuming the provider sets the flag correctly.
        // For safety/strictness, it's better if AppColors exposed the named colors directly (like surface1Dark).
        // BUT, since we used private variables for those, we have to rely on the getters OR Update AppColors to expose them.
        // The Plan: We'll modify AppColors.dart's private variables to public or assume the getters return the correct value
        // based on the isDarkMode flag.
        // ACTUALLY: When we construct ThemeData, we don't want to rely on the static flag 'isDarkMode' because
        // that flag changes at runtime. Valid ThemeData should be consistent.
        // We should fix this by using the getters that route to the correct color, BUT we need to ensure the flag is set.
        // BETTER APPROACH: Use hardcoded colors here matching AppColors definitions to ensure ThemeData is immutable and correct.

        background: Color(0xFF050505),
        error: AppColors.error,
      ),

      // Text Theme
      textTheme: TextTheme(
        displayLarge: AppTypography.displayLarge,
        displayMedium: AppTypography.displayMedium,
        displaySmall: AppTypography.displaySmall,
        headlineLarge: AppTypography.headlineLarge,
        headlineMedium: AppTypography.headlineMedium,
        headlineSmall: AppTypography.headlineSmall,
        titleLarge: AppTypography.titleLarge,
        titleMedium: AppTypography.titleMedium,
        titleSmall: AppTypography.titleSmall,
        bodyLarge: AppTypography.bodyLarge,
        bodyMedium: AppTypography.bodyMedium,
        bodySmall: AppTypography.bodySmall,
        labelLarge: AppTypography.labelLarge,
        labelMedium: AppTypography.labelMedium,
        labelSmall: AppTypography.labelSmall,
      ),

      // Component Themes
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),

      dividerTheme: const DividerThemeData(
        color: Color(0xFF18181B), // AppColors._dividerDark
        thickness: 1,
      ),

      iconTheme: const IconThemeData(
        color: Color(0xFFFFFFFF), // AppColors._textPrimaryDark
      ),
    );
  }

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      fontFamily: AppTypography.fontFamily,
      fontFamilyFallback: AppTypography.fallbackFonts,
      scaffoldBackgroundColor:
          const Color(0xFFFFFFFF), // AppColors._backgroundLight
      primaryColor: AppColors.primary,

      // Color Scheme
      colorScheme: ColorScheme.light(
        primary: AppColors.primary,
        secondary: AppColors.gradientEnd,
        surface: Color(0xFFF9FAFB), // AppColors._surface1Light
        background: Color(0xFFFFFFFF), // AppColors._backgroundLight
        error: AppColors.error,
      ),

      // Text Theme
      textTheme: TextTheme(
        displayLarge:
            AppTypography.displayLarge.copyWith(color: const Color(0xFF111827)),
        displayMedium: AppTypography.displayMedium
            .copyWith(color: const Color(0xFF111827)),
        displaySmall:
            AppTypography.displaySmall.copyWith(color: const Color(0xFF111827)),
        headlineLarge: AppTypography.headlineLarge
            .copyWith(color: const Color(0xFF111827)),
        headlineMedium: AppTypography.headlineMedium
            .copyWith(color: const Color(0xFF111827)),
        headlineSmall: AppTypography.headlineSmall
            .copyWith(color: const Color(0xFF111827)),
        titleLarge:
            AppTypography.titleLarge.copyWith(color: const Color(0xFF111827)),
        titleMedium:
            AppTypography.titleMedium.copyWith(color: const Color(0xFF111827)),
        titleSmall:
            AppTypography.titleSmall.copyWith(color: const Color(0xFF111827)),
        bodyLarge:
            AppTypography.bodyLarge.copyWith(color: const Color(0xFF4B5563)),
        bodyMedium:
            AppTypography.bodyMedium.copyWith(color: const Color(0xFF4B5563)),
        bodySmall:
            AppTypography.bodySmall.copyWith(color: const Color(0xFF4B5563)),
        labelLarge:
            AppTypography.labelLarge.copyWith(color: const Color(0xFF111827)),
        labelMedium:
            AppTypography.labelMedium.copyWith(color: const Color(0xFF111827)),
        labelSmall:
            AppTypography.labelSmall.copyWith(color: const Color(0xFF111827)),
      ),

      // Component Themes
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        iconTheme: IconThemeData(color: Color(0xFF111827)),
      ),

      dividerTheme: const DividerThemeData(
        color: Color(0xFFF3F4F6), // AppColors._dividerLight
        thickness: 1,
      ),

      iconTheme: const IconThemeData(
        color: Color(0xFF111827), // AppColors.textPrimaryLight
      ),
    );
  }
}
