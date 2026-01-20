import 'package:flutter/material.dart';
import 'package:pod/core/theme/app_colors.dart';
import 'package:pod/core/theme/app_theme.dart';
import 'package:pod/core/utils/haptics.dart';
import 'package:pod/core/utils/helpers/shared_prefs.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'theme_provider.g.dart';

enum AppThemeMode {
  dark,
  light,
  system,
}

@riverpod
class ThemeController extends _$ThemeController {
  @override
  FutureOr<AppThemeMode> build() async {
    final prefs = await ref.read(sharedPrefsProvider.future);
    final savedMode = await prefs.getThemeMode();

    if (savedMode != null) {
      return AppThemeMode.values.firstWhere(
        (e) => e.name == savedMode,
        orElse: () => AppThemeMode.dark,
      );
    }

    return AppThemeMode.dark;
  }

  Future<void> setTheme(AppThemeMode mode) async {
    state = const AsyncValue.loading();

    state = await AsyncValue.guard(() async {
      final prefs = await ref.read(sharedPrefsProvider.future);
      await prefs.setThemeMode(mode.name);

      // Haptic feedback
      AppHaptics.light();

      // Update AppColors static state (important for easy access)
      AppColors.isDarkMode = mode == AppThemeMode.dark ||
          (mode == AppThemeMode.system &&
              WidgetsBinding.instance.platformDispatcher.platformBrightness ==
                  Brightness.dark);

      return mode;
    });
  }

  ThemeData get currentTheme {
    final mode = state.valueOrNull ?? AppThemeMode.dark;
    switch (mode) {
      case AppThemeMode.dark:
        return AppTheme.darkTheme;
      case AppThemeMode.light:
        return AppTheme.lightTheme;
      case AppThemeMode.system:
        final brightness =
            WidgetsBinding.instance.platformDispatcher.platformBrightness;
        return brightness == Brightness.dark
            ? AppTheme.darkTheme
            : AppTheme.lightTheme;
    }
  }

  ThemeMode get themeMode {
    final mode = state.valueOrNull ?? AppThemeMode.dark;
    switch (mode) {
      case AppThemeMode.dark:
        return ThemeMode.dark;
      case AppThemeMode.light:
        return ThemeMode.light;
      case AppThemeMode.system:
        return ThemeMode.system;
    }
  }
}
