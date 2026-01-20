import 'package:flutter/services.dart';

enum HapticType {
  light, // Button tap, toggle
  medium, // Selection change, tab switch
  heavy, // Success action (save, send)
  success, // Task completed
  warning, // Destructive action warning
  error, // Error occurred
  selection, // List item selection
}

class AppHaptics {
  const AppHaptics._();

  static Future<void> feedback(HapticType type) async {
    switch (type) {
      case HapticType.light:
        await HapticFeedback.lightImpact();
        break;
      case HapticType.medium:
        await HapticFeedback.mediumImpact();
        break;
      case HapticType.heavy:
        await HapticFeedback.heavyImpact();
        break;
      case HapticType.selection:
        await HapticFeedback.selectionClick();
        break;
      case HapticType.success:
        await HapticFeedback.mediumImpact();
        // On Android, we might want to vibrate differently.
        // For now, mapping to standard haptics.
        break;
      case HapticType.warning:
        await HapticFeedback.heavyImpact();
        break;
      case HapticType.error:
        await HapticFeedback.heavyImpact();
        await Future.delayed(const Duration(milliseconds: 100));
        await HapticFeedback.lightImpact();
        break;
    }
  }

  // Quick helpers
  static Future<void> light() => feedback(HapticType.light);
  static Future<void> medium() => feedback(HapticType.medium);
  static Future<void> heavy() => feedback(HapticType.heavy);
  static Future<void> selection() => feedback(HapticType.selection);
  static Future<void> error() => feedback(HapticType.error);
}
