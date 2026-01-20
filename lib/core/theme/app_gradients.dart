import 'package:flutter/material.dart';
import 'package:pod/core/theme/app_colors.dart';

class AppGradients {
  const AppGradients._();

  static const LinearGradient primary = LinearGradient(
    colors: [
      AppColors.gradientStart,
      AppColors.gradientMiddle,
      AppColors.gradientEnd,
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient primaryHorizontal = LinearGradient(
    colors: [
      AppColors.gradientStart,
      AppColors.gradientEnd,
    ],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );

  static const LinearGradient primaryVertical = LinearGradient(
    colors: [
      AppColors.gradientStart,
      AppColors.gradientEnd,
    ],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static RadialGradient get surfaceGlow => RadialGradient(
        colors: [
          AppColors.gradientStart.withOpacity(0.08),
          Colors.transparent,
        ],
        radius: 1.5,
      );
}
