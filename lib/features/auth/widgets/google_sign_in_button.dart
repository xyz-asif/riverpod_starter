import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pod/core/theme/app_colors.dart';
import 'package:pod/core/theme/app_text_styles.dart';
import 'package:pod/core/utils/haptics.dart';

/// Custom styled Google Sign-In button with loading state
class GoogleSignInButton extends StatelessWidget {
  final bool isLoading;
  final VoidCallback onPressed;

  const GoogleSignInButton({
    super.key,
    required this.isLoading,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 56.h,
      decoration: BoxDecoration(
        color: AppColors.surface2,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppColors.border),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: isLoading
              ? null
              : () {
                  AppHaptics.feedback(HapticType.light);
                  onPressed();
                },
          borderRadius: BorderRadius.circular(12.r),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (isLoading)
                SizedBox(
                  width: 24.r,
                  height: 24.r,
                  child: CircularProgressIndicator(
                    strokeWidth: 2.5,
                    color: AppColors.textPrimary,
                  ),
                )
              else ...[
                // Google "G" logo placeholder
                _GoogleLogoPlaceholder(size: 24.r),
                SizedBox(width: 12.w),
                Text(
                  'Continue with Google',
                  style: AppTextStyles.button.copyWith(
                    color: AppColors.textPrimary,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// Google logo placeholder (simple "G" icon)
class _GoogleLogoPlaceholder extends StatelessWidget {
  final double size;

  const _GoogleLogoPlaceholder({required this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(4.r),
      ),
      child: Center(
        child: Text(
          'G',
          style: TextStyle(
            fontSize: (size * 0.67).sp, // 16sp for 24r size
            fontWeight: FontWeight.w700,
            color: const Color(0xFF4285F4), // Google Blue
          ),
        ),
      ),
    );
  }
}
