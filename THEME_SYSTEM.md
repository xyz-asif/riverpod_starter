# THEME_SYSTEM.md

## Feature: Theme System & Design Foundation

---

## Overview

A comprehensive design system establishing the visual foundation for Anchor. This includes a premium dark theme (default), optional light theme, color palettes, typography, spacing, animations, and haptic feedback utilities. The system is built for consistency, accessibility, and easy theme switching.

---

## Design Philosophy

- **Premium & Minimal**: Inspired by CRED, Linear, Spotify
- **Dark-First**: Deep blacks with subtle elevation through surface colors
- **Vibrant Accents**: Purple-to-pink gradient as signature brand element
- **Motion with Purpose**: Every animation serves a function
- **Tactile Feedback**: Haptics confirm every meaningful action

---

## Color System

### Dark Theme (Default)

```dart
// Background & Surfaces (Elevation through lightness)
background:       #050505   // True black for OLED
surface1:         #0A0A0A   // Cards, bottom sheets (lowest elevation)
surface2:         #121212   // Elevated cards, modals
surface3:         #1A1A1A   // Highest elevation, floating elements
surfaceHover:     #252525   // Hover/press states

// Brand Gradient (Signature - use sparingly)
gradientStart:    #8B5CF6   // Purple
gradientMiddle:   #A855F7   // Purple-Pink
gradientEnd:      #EC4899   // Pink

// Primary Actions
primary:          #8B5CF6   // Buttons, links, active states
primaryHover:     #7C3AED   // Pressed state

// Text Hierarchy
textPrimary:      #FFFFFF   // Headings, important text (100%)
textSecondary:    #A1A1AA   // Body text, descriptions (65%)
textTertiary:     #71717A   // Captions, hints, disabled (45%)
textInverse:      #050505   // Text on light/gradient backgrounds

// Semantic Colors
success:          #22C55E   // Green - confirmations, online
successSoft:      #22C55E1A // 10% opacity - success backgrounds
error:            #EF4444   // Red - errors, destructive
errorSoft:        #EF44441A // 10% opacity - error backgrounds
warning:          #F59E0B   // Amber - warnings, pending
warningSoft:      #F59E0B1A // 10% opacity - warning backgrounds
info:             #3B82F6   // Blue - information
infoSoft:         #3B82F61A // 10% opacity - info backgrounds

// Borders & Dividers
border:           #27272A   // Subtle borders
borderLight:      #3F3F46   // More visible borders
divider:          #18181B   // List dividers

// Overlays
overlay:          #000000B3 // 70% black - modal overlays
overlayLight:     #00000080 // 50% black - lighter overlay
```

### Light Theme (Optional)

```dart
// Background & Surfaces
background:       #FFFFFF
surface1:         #F9FAFB
surface2:         #F3F4F6
surface3:         #E5E7EB
surfaceHover:     #D1D5DB

// Brand Gradient (Same as dark)
gradientStart:    #8B5CF6
gradientMiddle:   #A855F7
gradientEnd:      #EC4899

// Primary Actions
primary:          #7C3AED   // Slightly darker for light bg
primaryHover:     #6D28D9

// Text Hierarchy
textPrimary:      #111827   // Near black
textSecondary:    #4B5563   // Gray 600
textTertiary:     #9CA3AF   // Gray 400
textInverse:      #FFFFFF

// Semantic (Same hues, adjusted for light bg)
success:          #16A34A
successSoft:      #22C55E1A
error:            #DC2626
errorSoft:        #EF44441A
warning:          #D97706
warningSoft:      #F59E0B1A
info:             #2563EB
infoSoft:         #3B82F61A

// Borders & Dividers
border:           #E5E7EB
borderLight:      #D1D5DB
divider:          #F3F4F6

// Overlays
overlay:          #0000004D // 30% black
overlayLight:     #00000026 // 15% black
```

---

## Typography

### Font Family

```dart
fontFamily: 'Cera Pro'
fallback: 'SF Pro Display', 'Roboto', system-ui
```

### Type Scale

```dart
// Display - Hero sections, splash
displayLarge:     48.sp, weight: 700, letterSpacing: -1.5
displayMedium:    36.sp, weight: 700, letterSpacing: -1.0
displaySmall:     32.sp, weight: 600, letterSpacing: -0.5

// Headlines - Screen titles, section headers
headlineLarge:    28.sp, weight: 600, letterSpacing: -0.5
headlineMedium:   24.sp, weight: 600, letterSpacing: -0.25
headlineSmall:    20.sp, weight: 600, letterSpacing: 0

// Title - Card titles, list headers
titleLarge:       18.sp, weight: 600, letterSpacing: 0
titleMedium:      16.sp, weight: 600, letterSpacing: 0.1
titleSmall:       14.sp, weight: 600, letterSpacing: 0.1

// Body - Main content
bodyLarge:        16.sp, weight: 400, letterSpacing: 0.25, lineHeight: 1.5
bodyMedium:       14.sp, weight: 400, letterSpacing: 0.2, lineHeight: 1.5
bodySmall:        12.sp, weight: 400, letterSpacing: 0.2, lineHeight: 1.4

// Label - Buttons, chips, tags
labelLarge:       16.sp, weight: 600, letterSpacing: 0.5
labelMedium:      14.sp, weight: 500, letterSpacing: 0.5
labelSmall:       12.sp, weight: 500, letterSpacing: 0.5

// Caption - Timestamps, hints
caption:          12.sp, weight: 400, letterSpacing: 0.3
captionSmall:     10.sp, weight: 400, letterSpacing: 0.3
```

---

## Spacing System

```dart
// Base unit: 4.r
spacing: {
  xxs:    2.r    // Micro spacing
  xs:     4.r    // Tight spacing
  sm:     8.r    // Small gaps
  md:     12.r   // Medium gaps
  lg:     16.r   // Standard padding
  xl:     24.r   // Large sections
  xxl:    32.r   // Screen padding top/bottom
  xxxl:   48.r   // Hero sections
}

// Standard Paddings
screenPaddingH:   20.w    // Horizontal screen padding
screenPaddingV:   24.h    // Vertical screen padding
cardPadding:      16.r    // Inside cards
listItemPadding:  EdgeInsets.symmetric(horizontal: 20.w, vertical: 14.h)
```

---

## Border Radius

```dart
radius: {
  xs:     4.r    // Chips, small tags
  sm:     8.r    // Buttons, inputs
  md:     12.r   // Cards, list items
  lg:     16.r   // Modals, images
  xl:     20.r   // Bottom sheets top corners
  xxl:    24.r   // Large cards
  full:   999.r  // Circular/pill shapes
}
```

---

## Elevation & Shadows

For dark theme, we use surface colors instead of shadows. For light theme:

```dart
// Light theme shadows only
shadow: {
  sm: BoxShadow(
    color: #0000000D,      // 5% black
    blurRadius: 4,
    offset: Offset(0, 2)
  ),
  md: BoxShadow(
    color: #0000001A,      // 10% black
    blurRadius: 8,
    offset: Offset(0, 4)
  ),
  lg: BoxShadow(
    color: #00000026,      // 15% black
    blurRadius: 16,
    offset: Offset(0, 8)
  )
}
```

---

## Animation Durations

```dart
duration: {
  instant:    50ms    // Haptic feedback response
  fast:       150ms   // Button press, toggle
  normal:     250ms   // Page transitions, modals
  slow:       350ms   // Complex animations
  slower:     500ms   // Onboarding, hero animations
}

curves: {
  default:    Curves.easeOutCubic       // Most animations
  enter:      Curves.easeOut            // Elements appearing
  exit:       Curves.easeIn             // Elements leaving
  bounce:     Curves.elasticOut         // Playful feedback
  spring:     Curves.easeOutBack        // Overshoot effect
}
```

---

## Haptic Feedback Utility

```dart
// lib/core/utils/haptics.dart

enum HapticType {
  light,      // Button tap, toggle
  medium,     // Selection change, tab switch
  heavy,      // Success action (save, send)
  success,    // Task completed
  warning,    // Destructive action warning
  error,      // Error occurred
  selection,  // List item selection
}

// Usage:
// AppHaptics.feedback(HapticType.heavy)  // On successful save
// AppHaptics.feedback(HapticType.light)  // On button tap
// AppHaptics.feedback(HapticType.error)  // On error

// Implementation should use:
// - HapticFeedback.lightImpact()
// - HapticFeedback.mediumImpact()
// - HapticFeedback.heavyImpact()
// - HapticFeedback.selectionClick()
// For success/warning/error, combine with vibrate patterns on Android
```

---

## Gradient Utilities

```dart
// Brand gradient - use for:
// - Primary CTA buttons
// - Selected state indicators
// - Premium badges
// - Splash/onboarding accents

AppGradients.primary = LinearGradient(
  colors: [gradientStart, gradientMiddle, gradientEnd],
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
)

AppGradients.primaryHorizontal = LinearGradient(
  colors: [gradientStart, gradientEnd],
  begin: Alignment.centerLeft,
  end: Alignment.centerRight,
)

AppGradients.primaryVertical = LinearGradient(
  colors: [gradientStart, gradientEnd],
  begin: Alignment.topCenter,
  end: Alignment.bottomCenter,
)

// Subtle gradient for backgrounds
AppGradients.surfaceGlow = RadialGradient(
  colors: [gradientStart.withOpacity(0.08), Colors.transparent],
  radius: 1.5,
)
```

---

## Theme Provider

```dart
// Theme mode options
enum AppThemeMode {
  dark,     // Force dark
  light,    // Force light  
  system,   // Follow system setting
}

// Persist in SharedPreferences with key: 'app_theme_mode'
// Default: AppThemeMode.dark

// Provider should:
// 1. Load saved theme on app start
// 2. Listen to system brightness changes when mode is 'system'
// 3. Provide current ThemeData to MaterialApp
// 4. Expose method to change theme with haptic feedback
```

---

## File Structure

```
lib/core/theme/
├── app_colors.dart           // AppColors class with dark/light variants
├── app_typography.dart       // AppTextStyles class
├── app_theme.dart           // ThemeData configurations
├── app_gradients.dart       // Gradient definitions
├── app_shadows.dart         // Shadow definitions (light theme)
├── app_animations.dart      // Duration & curve constants
└── theme_provider.dart      // Riverpod theme state management

lib/core/utils/
└── haptics.dart             // HapticFeedback utility class

lib/core/constants/
└── app_sizes.dart           // UPDATE existing with new spacing values
```

---

## Implementation Requirements

### 1. AppColors Class

- Use static getters that read from current theme
- Example: `AppColors.background` returns dark or light based on active theme
- Include `isDark` getter to check current mode

### 2. AppTextStyles Class

- All styles must use `.sp` for font sizes
- Include color parameter with default to `textPrimary`
- Provide `copyWith` for easy customization

### 3. Theme Provider (Riverpod)

```dart
@riverpod
class ThemeController extends _$ThemeController {
  @override
  AppThemeMode build() {
    // Load from SharedPreferences
    // Default to AppThemeMode.dark
  }

  Future<void> setTheme(AppThemeMode mode) async {
    // Save to SharedPreferences
    // Trigger haptic feedback (light)
    // Update state
  }

  ThemeData get currentTheme {
    // Return appropriate ThemeData
  }
}
```

### 4. Update main.dart

- Wrap MaterialApp with theme consumer
- Pass `theme` and `darkTheme` from provider
- Set `themeMode` based on provider state

### 5. Haptics Utility

- Must work on both iOS and Android
- Gracefully handle devices without haptic support
- Use `HapticFeedback` from Flutter services

---

## Acceptance Criteria

- [ ] Dark theme is default and looks premium (CRED-like)
- [ ] Light theme is clean and accessible
- [ ] Theme can be toggled from anywhere (for testing)
- [ ] All colors accessible via `AppColors.colorName`
- [ ] All text styles accessible via `AppTextStyles.styleName`
- [ ] Typography uses Cera Pro with proper fallbacks
- [ ] All sizes use ScreenUtil extensions (`.r`, `.sp`, `.w`, `.h`)
- [ ] Haptic feedback utility works on tap
- [ ] Gradients render correctly
- [ ] Theme persists across app restarts
- [ ] System theme option follows device setting
- [ ] No hardcoded colors anywhere in existing code
- [ ] Animation constants available app-wide

---

## Testing Checklist

1. Toggle theme dark → light → system → dark
2. Kill app and reopen - theme should persist
3. Change system theme - app should respond if in system mode
4. Verify all text is readable in both themes
5. Verify gradients display correctly
6. Test haptics on physical device (iOS + Android)
7. Check OLED black renders true black (#050505)

---

## Visual References

**Dark Theme Inspiration:**
- CRED app (deep blacks, premium feel)
- Linear app (clean surfaces, purple accents)
- Spotify (vibrant on dark)

**Light Theme Inspiration:**
- Apple Notes (clean whites)
- Notion (subtle grays)

---

## Notes for Code Generator

1. **DO NOT** use `Color(0xFF...)` inline - always use `AppColors`
2. **DO NOT** use `TextStyle()` inline - always use `AppTextStyles`
3. **DO NOT** hardcode spacing - use `AppSizes` or the spacing constants
4. **ALWAYS** use ScreenUtil extensions for dimensions
5. **ALWAYS** add haptic feedback on user interactions
6. **ENSURE** theme provider is initialized before app renders

---

## Dependencies Required

```yaml
# Already in project:
flutter_screenutil: ^5.9.0
flutter_riverpod: ^2.4.9
riverpod_annotation: ^2.3.3
shared_preferences: ^2.2.2

# No additional dependencies needed
```

---

## Existing Files to Update

### 1. app_colors.dart (REPLACE ENTIRELY)
Replace current content with new color system supporting dark/light themes.

### 2. app_theme.dart (REPLACE ENTIRELY)  
Replace current content with new ThemeData for both dark and light modes.

### 3. app_sizes.dart (UPDATE)
Add new spacing constants while keeping existing ones for backward compatibility.

### 4. shared_prefs.dart (ADD METHODS)
Add methods for theme persistence:
- `getThemeMode()` 
- `setThemeMode(AppThemeMode mode)`

### 5. main.dart (UPDATE)
- Add theme provider consumer
- Update MaterialApp theme configuration

---

## API Endpoints Used

None - this is a client-side only feature.

---

## Models Required

```dart
// lib/core/theme/theme_provider.dart

enum AppThemeMode {
  dark,
  light,
  system,
}
```

---

## Screens

No new screens - this is infrastructure.

---

## Widgets (Reusable)

None created directly, but this enables all future widgets.

---

## State Management

```dart
// Provider: themeControllerProvider
// Type: AsyncNotifier<AppThemeMode>
// Persists to: SharedPreferences key 'app_theme_mode'
```

---

## Dependencies on Other Features

None - this is the foundation.

---

## Features That Depend on This

ALL subsequent features depend on this theme system.

---

*This theme system forms the foundation for all subsequent features. Every UI component will inherit from these definitions.*
