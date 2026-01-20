import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pod/core/theme/app_colors.dart';
import 'package:pod/core/theme/app_gradients.dart';

/// Animated gradient logo with glow effect for auth screens
class AuthLogo extends StatelessWidget {
  final double? size;
  final bool animate;

  const AuthLogo({
    super.key,
    this.size,
    this.animate = false,
  });

  @override
  Widget build(BuildContext context) {
    final logoSize = size ?? 100.r;
    final iconSize = (size ?? 100) * 0.56; // 56% of container size

    return Container(
      width: logoSize,
      height: logoSize,
      decoration: BoxDecoration(
        gradient: AppGradients.primary,
        borderRadius: BorderRadius.circular(24.r),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.3),
            blurRadius: 40,
            spreadRadius: 0,
          ),
        ],
      ),
      child: Icon(
        Icons.anchor_rounded,
        size: iconSize,
        color: AppColors.white,
      ),
    );
  }
}
