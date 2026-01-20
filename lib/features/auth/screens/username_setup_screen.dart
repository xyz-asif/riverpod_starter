import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:pod/core/common_widgets/app_button.dart';
import 'package:pod/core/routing/routes.dart';
import 'package:pod/core/theme/app_colors.dart';
import 'package:pod/core/theme/app_text_styles.dart';
import 'package:pod/core/utils/haptics.dart';
import 'package:pod/core/utils/snackbar.dart';
import 'package:pod/features/auth/controllers/auth_controller.dart';
import 'package:pod/features/auth/repositories/auth_repository.dart';
import 'package:pod/features/auth/widgets/username_input.dart';

class UsernameSetupScreen extends ConsumerStatefulWidget {
  const UsernameSetupScreen({super.key});

  @override
  ConsumerState<UsernameSetupScreen> createState() =>
      _UsernameSetupScreenState();
}

class _UsernameSetupScreenState extends ConsumerState<UsernameSetupScreen> {
  final _usernameController = TextEditingController();
  final _focusNode = FocusNode();
  Timer? _debounceTimer;

  String _username = '';
  bool _isChecking = false;
  bool? _isAvailable;
  String? _validationError;

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(() {
      if (_focusNode.hasFocus) {
        AppHaptics.feedback(HapticType.selection);
      }
      setState(() {}); // Rebuild to update border color
    });
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _focusNode.dispose();
    _debounceTimer?.cancel();
    super.dispose();
  }

  String? _validateUsername(String username) {
    if (username.isEmpty) {
      return null; // No error for empty
    }

    if (username.length < 3) {
      return 'Username must be at least 3 characters';
    }

    if (username.length > 20) {
      return 'Username cannot exceed 20 characters';
    }

    if (!RegExp(r'^[a-zA-Z0-9_]+$').hasMatch(username)) {
      return 'Only letters, numbers, and underscores allowed';
    }

    if (username.startsWith('_') || username.endsWith('_')) {
      return 'Cannot start or end with underscore';
    }

    return null;
  }

  void _onUsernameChanged(String value) {
    setState(() {
      _username = value.toLowerCase();
      _validationError = _validateUsername(_username);
      _isAvailable = null;
    });

    // Cancel previous timer
    _debounceTimer?.cancel();

    // Don't check if validation error exists
    if (_validationError != null || _username.length < 3) {
      return;
    }

    // Debounce API call (500ms)
    _debounceTimer = Timer(const Duration(milliseconds: 500), () {
      _checkAvailability(_username);
    });
  }

  Future<void> _checkAvailability(String username) async {
    setState(() => _isChecking = true);

    try {
      final repo = await ref.read(authRepositoryProvider.future);
      final isAvailable = await repo.checkUsernameAvailability(username);

      // Only update if username hasn't changed
      if (_username == username) {
        setState(() {
          _isAvailable = isAvailable;
          _isChecking = false;
        });

        AppHaptics.feedback(
          isAvailable ? HapticType.success : HapticType.warning,
        );
      }
    } catch (e) {
      setState(() => _isChecking = false);
    }
  }

  Future<void> _handleSubmit() async {
    if (_validationError != null || _isAvailable != true) {
      AppHaptics.feedback(HapticType.error);
      return;
    }

    AppHaptics.feedback(HapticType.light);
    await ref.read(authControllerProvider.notifier).setUsername(_username);
  }

  bool get _canSubmit =>
      _username.isNotEmpty &&
      _validationError == null &&
      _isAvailable == true &&
      !_isChecking;

  @override
  Widget build(BuildContext context) {
    // Listen for result
    ref.listen(authControllerProvider, (prev, next) {
      next.whenOrNull(
        data: (user) {
          if (user != null && user.username == _username) {
            AppHaptics.feedback(HapticType.success);
            context.go(Routes.home);
          }
        },
        error: (error, _) {
          AppHaptics.feedback(HapticType.error);
          AppSnackBar.error(
            context,
            'Failed to set username. Please try again.',
          );
        },
      );
    });

    final authState = ref.watch(authControllerProvider);
    final isLoading = authState.isLoading;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(24.r),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 40.h),

              // Title
              Text(
                'Choose your username',
                style: AppTextStyles.h2.copyWith(
                  color: AppColors.textPrimary,
                ),
              ),

              SizedBox(height: 8.h),

              // Subtitle
              Text(
                'This is how others will find and mention you on Anchor',
                style: AppTextStyles.bodyMedium.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),

              SizedBox(height: 32.h),

              // Username input
              UsernameInput(
                controller: _usernameController,
                focusNode: _focusNode,
                onChanged: _onUsernameChanged,
                isChecking: _isChecking,
                isAvailable: _isAvailable,
                validationError: _validationError,
              ),

              SizedBox(height: 8.h),

              // Availability message
              _buildAvailabilityMessage(),

              SizedBox(height: 24.h),

              // Requirements list
              _buildRequirements(),

              const Spacer(),

              // Continue button
              AppButton(
                text: 'Continue',
                onPressed: _canSubmit && !isLoading ? _handleSubmit : null,
                isLoading: isLoading,
              ),

              SizedBox(height: 24.h),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAvailabilityMessage() {
    if (_username.isEmpty) return const SizedBox.shrink();

    if (_isChecking) {
      return Text(
        'Checking availability...',
        style: AppTextStyles.bodySmall.copyWith(color: AppColors.textTertiary),
      );
    }

    if (_validationError != null) {
      return Text(
        _validationError!,
        style: AppTextStyles.bodySmall.copyWith(color: AppColors.error),
      );
    }

    if (_isAvailable == true) {
      return Text(
        '✓ Username is available',
        style: AppTextStyles.bodySmall.copyWith(color: AppColors.success),
      );
    }

    if (_isAvailable == false) {
      return Text(
        '✗ Username is already taken',
        style: AppTextStyles.bodySmall.copyWith(color: AppColors.error),
      );
    }

    return const SizedBox.shrink();
  }

  Widget _buildRequirements() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _RequirementItem(
          text: '3-20 characters',
          isMet: _username.length >= 3 && _username.length <= 20,
          isActive: _username.isNotEmpty,
        ),
        SizedBox(height: 4.h),
        _RequirementItem(
          text: 'Letters, numbers, underscores only',
          isMet: RegExp(r'^[a-zA-Z0-9_]+$').hasMatch(_username),
          isActive: _username.isNotEmpty,
        ),
        SizedBox(height: 8.h),
        Row(
          children: [
            Icon(
              Icons.info_outline_rounded,
              size: 14.r,
              color: AppColors.textTertiary,
            ),
            SizedBox(width: 6.w),
            Text(
              'Username cannot be changed later',
              style: AppTextStyles.caption.copyWith(
                color: AppColors.textTertiary,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _RequirementItem extends StatelessWidget {
  final String text;
  final bool isMet;
  final bool isActive;

  const _RequirementItem({
    required this.text,
    required this.isMet,
    required this.isActive,
  });

  @override
  Widget build(BuildContext context) {
    Color color = AppColors.textTertiary;
    if (isActive) {
      color = isMet ? AppColors.success : AppColors.error;
    }

    return Row(
      children: [
        Icon(
          isMet ? Icons.check_circle_rounded : Icons.circle_outlined,
          size: 14.r,
          color: color,
        ),
        SizedBox(width: 8.w),
        Text(
          text,
          style: AppTextStyles.bodySmall.copyWith(color: color),
        ),
      ],
    );
  }
}
