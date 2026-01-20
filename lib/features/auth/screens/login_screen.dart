import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:pod/core/config/app_config.dart';
import 'package:pod/core/routing/routes.dart';
import 'package:pod/core/theme/app_colors.dart';
import 'package:pod/core/theme/app_gradients.dart';
import 'package:pod/core/theme/app_text_styles.dart';
import 'package:pod/core/utils/haptics.dart';
import 'package:pod/core/utils/snackbar.dart';
import 'package:pod/features/auth/controllers/auth_controller.dart';
import 'package:pod/features/auth/widgets/auth_logo.dart';
import 'package:pod/features/auth/widgets/google_sign_in_button.dart';

class LoginScreen extends ConsumerWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Listen for auth state changes
    ref.listen(authControllerProvider, (previous, next) {
      next.whenOrNull(
        data: (user) {
          if (user != null) {
            AppHaptics.feedback(HapticType.success);

            // Check if username setup is required
            final authResult = ref.read(authResultStateProvider);
            if (authResult?.requiresUsername == true) {
              context.go(Routes.setUsername);
            } else {
              context.go(Routes.home);
            }
          }
        },
        error: (error, stack) {
          AppHaptics.feedback(HapticType.error);

          String message = 'Sign in failed. Please try again.';
          if (error.toString().contains('canceled') ||
              error.toString().contains('cancelled')) {
            message = 'Sign in was cancelled.';
          } else if (error.toString().contains('network')) {
            message = 'No internet connection.';
          }

          AppSnackBar.error(context, message);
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
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Spacer(),

              // Logo with glow effect
              const AuthLogo(),

              SizedBox(height: 24.h),

              // App name with gradient
              ShaderMask(
                shaderCallback: (bounds) =>
                    AppGradients.primaryHorizontal.createShader(bounds),
                child: Text(
                  'Anchor',
                  style: AppTextStyles.h1.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),

              SizedBox(height: 8.h),

              // Tagline
              Text(
                'Your digital collection box',
                style: AppTextStyles.bodyMedium.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),

              const Spacer(),

              // Google Sign-In Button
              GoogleSignInButton(
                isLoading: isLoading,
                onPressed: () {
                  ref.read(authControllerProvider.notifier).loginWithGoogle();
                },
              ),

              SizedBox(height: 24.h),

              // Legal text
              Text.rich(
                TextSpan(
                  text: 'By continuing, you agree to our ',
                  style: AppTextStyles.caption.copyWith(
                    color: AppColors.textTertiary,
                  ),
                  children: [
                    TextSpan(
                      text: 'Terms',
                      style: AppTextStyles.caption.copyWith(
                        color: AppColors.primary,
                        decoration: TextDecoration.underline,
                      ),
                      recognizer: TapGestureRecognizer()
                        ..onTap = () {
                          // TODO: Open terms page
                        },
                    ),
                    const TextSpan(text: ' & '),
                    TextSpan(
                      text: 'Privacy Policy',
                      style: AppTextStyles.caption.copyWith(
                        color: AppColors.primary,
                        decoration: TextDecoration.underline,
                      ),
                      recognizer: TapGestureRecognizer()
                        ..onTap = () {
                          // TODO: Open privacy policy page
                        },
                    ),
                  ],
                ),
                textAlign: TextAlign.center,
              ),

              // Dev login button (debug only)
              if (AppConfig.isDebug) ...[
                SizedBox(height: 24.h),
                TextButton(
                  onPressed: isLoading
                      ? null
                      : () {
                          AppHaptics.feedback(HapticType.light);
                          ref
                              .read(authControllerProvider.notifier)
                              .devLogin('dev@example.com');
                        },
                  child: Text(
                    'Dev Login (Debug)',
                    style: AppTextStyles.bodySmall.copyWith(
                      color: AppColors.textTertiary,
                    ),
                  ),
                ),
              ],

              SizedBox(height: 48.h),
            ],
          ),
        ),
      ),
    );
  }
}
