import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pod/core/theme/app_colors.dart';
import 'package:pod/core/theme/app_text_styles.dart';

/// Username input field with @ prefix and status indicator
class UsernameInput extends StatelessWidget {
  final TextEditingController controller;
  final FocusNode focusNode;
  final ValueChanged<String> onChanged;
  final bool isChecking;
  final bool? isAvailable;
  final String? validationError;

  const UsernameInput({
    super.key,
    required this.controller,
    required this.focusNode,
    required this.onChanged,
    required this.isChecking,
    required this.isAvailable,
    this.validationError,
  });

  Color _getBorderColor() {
    if (focusNode.hasFocus) {
      if (validationError != null) return AppColors.error;
      if (isAvailable == true) return AppColors.success;
      if (isAvailable == false) return AppColors.error;
      return AppColors.primary;
    }
    return AppColors.border;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface1,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: _getBorderColor(),
          width: focusNode.hasFocus ? 2 : 1,
        ),
      ),
      child: Row(
        children: [
          // @ prefix
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Text(
              '@',
              style: AppTextStyles.bodyLarge.copyWith(
                color: AppColors.textTertiary,
              ),
            ),
          ),
          // Divider
          Container(
            width: 1,
            height: 24.h,
            color: AppColors.border,
          ),
          // Input field
          Expanded(
            child: TextField(
              controller: controller,
              focusNode: focusNode,
              style: AppTextStyles.bodyLarge,
              decoration: InputDecoration(
                hintText: 'username',
                hintStyle: AppTextStyles.bodyLarge.copyWith(
                  color: AppColors.textTertiary,
                ),
                border: InputBorder.none,
                contentPadding:
                    EdgeInsets.symmetric(horizontal: 12.w, vertical: 16.h),
              ),
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z0-9_]')),
                LengthLimitingTextInputFormatter(20),
                // Convert to lowercase
                TextInputFormatter.withFunction((oldValue, newValue) {
                  return newValue.copyWith(
                    text: newValue.text.toLowerCase(),
                  );
                }),
              ],
              onChanged: onChanged,
            ),
          ),
          // Status indicator
          Padding(
            padding: EdgeInsets.only(right: 12.w),
            child: _buildStatusIndicator(),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusIndicator() {
    if (isChecking) {
      return SizedBox(
        width: 20.r,
        height: 20.r,
        child: CircularProgressIndicator(
          strokeWidth: 2,
          color: AppColors.textTertiary,
        ),
      );
    }

    if (controller.text.isEmpty) {
      return const SizedBox.shrink();
    }

    if (isAvailable == true) {
      return Icon(
        Icons.check_circle_rounded,
        color: AppColors.success,
        size: 20.r,
      );
    }

    if (isAvailable == false) {
      return Icon(
        Icons.cancel_rounded,
        color: AppColors.error,
        size: 20.r,
      );
    }

    return const SizedBox.shrink();
  }
}
