# SPLASH_ONBOARDING.md

## Feature: Splash Screen & Onboarding Flow

---

## Overview

The first impression of Anchor - a premium splash screen with animated logo reveal, followed by a smooth onboarding experience that communicates the app's value proposition. These screens set the tone for the entire app experience.

---

## User Stories

- As a new user, I see a polished splash screen that builds anticipation
- As a new user, I understand what Anchor does through clear onboarding
- As a new user, I can skip onboarding if I want to dive in immediately
- As a returning user, I see only the splash before going to home/login
- As a user, I feel the app is premium from the very first second

---

## Screens

### 1. Splash Screen
### 2. Onboarding Screen (3 pages + Get Started)

---

## Screen Specifications

---

### 1. Splash Screen

**File:** `lib/features/splash/splash_screen.dart`

**Duration:** 2-3 seconds total

#### Visual Layout

```
┌─────────────────────────────────────┐
│                                     │
│                                     │
│                                     │
│         ┌───────────────┐           │
│         │               │           │
│         │   ⚓ LOGO     │           │  ← Centered logo/icon
│         │               │           │
│         └───────────────┘           │
│                                     │
│            Anchor                   │  ← App name (optional, fades in)
│                                     │
│                                     │
│                                     │
│                                     │
│    ━━━━━━━━━━━━━━━━━━━━━━━━━━━     │  ← Subtle loading bar (optional)
│                                     │
└─────────────────────────────────────┘

Background: Gradient glow effect (subtle purple radial from center)
```

#### Animation Sequence

| Time | Animation |
|------|-----------|
| 0ms | Screen appears with `background` color |
| 100ms | Gradient glow starts fading in from center |
| 300ms | Logo scales up from 0.8 → 1.0 with fade in |
| 800ms | Logo fully visible |
| 1200ms | App name fades in below logo (if showing) |
| 2000ms | Begin exit transition |
| 2500ms | Navigate to next screen |

#### Logo Placeholder

```dart
// Placeholder container for logo
Container(
  width: 120.r,
  height: 120.r,
  decoration: BoxDecoration(
    // [PLACEHOLDER: App logo - Anchor icon with gradient]
    // Replace with actual logo asset: Image.asset('assets/images/logo.png')
    // Or use an icon temporarily:
    gradient: AppGradients.primary,
    borderRadius: BorderRadius.circular(28.r),
  ),
  child: Icon(
    Icons.anchor_rounded,
    size: 64.r,
    color: AppColors.textInverse,
  ),
)
```

#### Background Effect

```dart
// Subtle gradient glow behind logo
Container(
  decoration: BoxDecoration(
    gradient: RadialGradient(
      colors: [
        AppColors.primary.withOpacity(0.15),
        AppColors.background,
      ],
      radius: 0.8,
      center: Alignment.center,
    ),
  ),
)
```

#### Navigation Logic

```dart
// In splash_screen.dart
@override
void initState() {
  super.initState();
  _initializeApp();
}

Future<void> _initializeApp() async {
  // 1. Start animations
  _animationController.forward();
  
  // 2. Parallel: Check auth state while animating
  final prefs = await ref.read(sharedPrefsProvider.future);
  final isLoggedIn = await prefs.isLoggedIn();
  final hasSeenOnboarding = await prefs.hasSeenOnboarding();
  
  // 3. Wait for minimum splash duration (for branding)
  await Future.delayed(const Duration(milliseconds: 2500));
  
  // 4. Navigate based on state
  if (!mounted) return;
  
  if (isLoggedIn) {
    context.go(Routes.home);
  } else if (hasSeenOnboarding) {
    context.go(Routes.login);
  } else {
    context.go(Routes.onboarding);
  }
}
```

#### Haptics

- None on splash (passive screen)

---

### 2. Onboarding Screen

**File:** `lib/features/onboarding/onboarding_screen.dart`

**Pages:** 3 content pages + 1 final CTA page

#### Visual Layout (Each Page)

```
┌─────────────────────────────────────┐
│  Skip                               │  ← Top right, textSecondary
│                                     │
│                                     │
│         ┌───────────────┐           │
│         │               │           │
│         │  ILLUSTRATION │           │  ← 280.r x 280.r placeholder
│         │   PLACEHOLDER │           │
│         │               │           │
│         └───────────────┘           │
│                                     │
│                                     │
│     Save Everything You Love        │  ← Title (headlineLarge)
│                                     │
│     Capture links, images, and      │  ← Subtitle (bodyLarge, textSecondary)
│     ideas in beautifully organized  │
│     collections called Anchors.     │
│                                     │
│                                     │
│           ●  ○  ○  ○                │  ← Page indicator
│                                     │
│      ┌─────────────────────┐        │
│      │       Next          │        │  ← Primary button (gradient)
│      └─────────────────────┘        │
│                                     │
└─────────────────────────────────────┘
```

#### Page Content

**Page 1: Capture**
```dart
OnboardingPage(
  // [PLACEHOLDER ILLUSTRATION: 
  //  A glowing anchor icon with floating elements around it - 
  //  links, images, notes floating into the anchor.
  //  Style: Minimal, line art with gradient accents
  //  Size: 280.r x 280.r]
  illustrationPlaceholder: 'capture_illustration',
  illustrationIcon: Icons.download_rounded,  // Temporary icon
  title: 'Capture Everything',
  subtitle: 'Save links, images, notes, and files. One tap from anywhere - your ideas are safe.',
)
```

**Page 2: Organize**
```dart
OnboardingPage(
  // [PLACEHOLDER ILLUSTRATION:
  //  Multiple anchor boxes/containers with different icons,
  //  showing organization. Some boxes labeled "Design", "Dev", "Ideas"
  //  Style: Isometric or flat design with depth
  //  Size: 280.r x 280.r]
  illustrationPlaceholder: 'organize_illustration',
  illustrationIcon: Icons.folder_rounded,  // Temporary icon
  title: 'Stay Organized',
  subtitle: 'Group your saves into Anchors. Find anything instantly with powerful search.',
)
```

**Page 3: Discover**
```dart
OnboardingPage(
  // [PLACEHOLDER ILLUSTRATION:
  //  Connected nodes/people sharing anchors,
  //  showing the social/discovery aspect
  //  Style: Abstract network visualization with avatars
  //  Size: 280.r x 280.r]
  illustrationPlaceholder: 'discover_illustration',
  illustrationIcon: Icons.explore_rounded,  // Temporary icon
  title: 'Discover & Share',
  subtitle: 'Follow curators you love. Share your collections with the world or keep them private.',
)
```

**Page 4: Get Started (Final)**
```dart
OnboardingPage(
  // [PLACEHOLDER ILLUSTRATION:
  //  App logo with celebratory elements - sparkles, confetti
  //  Welcoming, ready-to-start vibe
  //  Style: Gradient glow, premium feel
  //  Size: 200.r x 200.r (slightly smaller)]
  illustrationPlaceholder: 'getstarted_illustration',
  illustrationIcon: Icons.rocket_launch_rounded,  // Temporary icon
  title: 'Ready to Start?',
  subtitle: 'Join thousands of creators organizing their digital world with Anchor.',
  isFinalPage: true,  // Changes button to "Get Started"
)
```

#### Illustration Placeholder Widget

```dart
// lib/features/onboarding/widgets/illustration_placeholder.dart

class IllustrationPlaceholder extends StatelessWidget {
  final IconData icon;
  final double size;
  final String placeholderLabel;  // For future replacement reference

  const IllustrationPlaceholder({
    super.key,
    required this.icon,
    this.size = 280,
    required this.placeholderLabel,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size.r,
      height: size.r,
      decoration: BoxDecoration(
        // Gradient border effect
        borderRadius: BorderRadius.circular(size.r * 0.2),
        gradient: LinearGradient(
          colors: [
            AppColors.primary.withOpacity(0.1),
            AppColors.gradientEnd.withOpacity(0.05),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: Border.all(
          color: AppColors.border,
          width: 1,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Animated icon with gradient
          ShaderMask(
            shaderCallback: (bounds) => AppGradients.primary.createShader(bounds),
            child: Icon(
              icon,
              size: (size * 0.35).r,
              color: Colors.white,
            ),
          ),
          SizedBox(height: 16.h),
          // Label for developer reference (remove in production)
          if (AppConfig.isDebug)
            Text(
              '[$placeholderLabel]',
              style: AppTextStyles.caption.copyWith(
                color: AppColors.textTertiary,
              ),
            ),
        ],
      ),
    );
  }
}
```

#### Page Indicator Widget

```dart
// lib/features/onboarding/widgets/page_indicator.dart

class PageIndicator extends StatelessWidget {
  final int currentPage;
  final int totalPages;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(totalPages, (index) {
        final isActive = index == currentPage;
        return AnimatedContainer(
          duration: AppAnimations.durationFast,
          curve: AppAnimations.curveDefault,
          margin: EdgeInsets.symmetric(horizontal: 4.w),
          width: isActive ? 24.w : 8.w,
          height: 8.h,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(4.r),
            color: isActive ? AppColors.primary : AppColors.surface3,
          ),
        );
      }),
    );
  }
}
```

#### Skip Button Behavior

- Visible on pages 1-3
- Hidden on final page (page 4)
- Tapping skips directly to login
- Mark `hasSeenOnboarding = true` in SharedPrefs

#### Button States

| Page | Button Text | Action |
|------|-------------|--------|
| 1-3 | "Next" | Go to next page |
| 4 | "Get Started" | Navigate to Login |

#### Animations

**Page Transitions:**
- Use `PageView` with custom `PageController`
- Content slides with parallax effect (illustration moves slower than text)
- Fade transition between pages

**Element Animations:**
```dart
// Staggered entrance animation for each page
// When page becomes active:
// 0ms    - Illustration fades in + scales from 0.9
// 150ms  - Title slides up + fades in
// 250ms  - Subtitle slides up + fades in
// 350ms  - Button slides up + fades in (if final page: pulse effect)
```

**Illustration Animation:**
```dart
// Subtle floating animation on illustrations
// Translate Y: oscillate ±8.h over 3 seconds
// Use AnimatedBuilder with sin wave
```

#### Haptics

- Page change: `HapticType.selection`
- Skip tap: `HapticType.light`
- Next button: `HapticType.light`
- Get Started button: `HapticType.medium`

---

## File Structure

```
lib/features/
├── splash/
│   └── splash_screen.dart
│
└── onboarding/
    ├── onboarding_screen.dart
    └── widgets/
        ├── onboarding_page.dart
        ├── illustration_placeholder.dart
        └── page_indicator.dart
```

---

## State Management

### Splash Screen
- No provider needed
- Direct SharedPrefs access for auth check
- Simple StatefulWidget with AnimationController

### Onboarding Screen
- Local PageController (no Riverpod needed)
- SharedPrefs to mark `hasSeenOnboarding`

```dart
// In onboarding_screen.dart
class OnboardingScreen extends ConsumerStatefulWidget {
  // ...
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final _pageController = PageController();
  int _currentPage = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _nextPage() {
    if (_currentPage < 3) {
      _pageController.nextPage(
        duration: AppAnimations.durationNormal,
        curve: AppAnimations.curveDefault,
      );
    } else {
      _completeOnboarding();
    }
  }

  void _skip() {
    _completeOnboarding();
  }

  Future<void> _completeOnboarding() async {
    final prefs = await ref.read(sharedPrefsProvider.future);
    await prefs.setHasSeenOnboarding();
    
    AppHaptics.feedback(HapticType.medium);
    
    if (mounted) {
      context.go(Routes.login);
    }
  }
}
```

---

## Navigation Flow

```
App Launch
    │
    ▼
┌─────────┐
│ Splash  │ ─── 2.5s animation ───┐
└─────────┘                       │
                                  ▼
                    ┌─────────────────────────┐
                    │ Check: isLoggedIn?      │
                    └─────────────────────────┘
                         │            │
                        YES          NO
                         │            │
                         ▼            ▼
                    ┌────────┐   ┌─────────────────┐
                    │  Home  │   │ hasSeenOnboard? │
                    └────────┘   └─────────────────┘
                                      │        │
                                     YES      NO
                                      │        │
                                      ▼        ▼
                                 ┌───────┐ ┌────────────┐
                                 │ Login │ │ Onboarding │
                                 └───────┘ └────────────┘
                                                │
                                    Complete/Skip
                                                │
                                                ▼
                                           ┌───────┐
                                           │ Login │
                                           └───────┘
```

---

## API Endpoints Used

None - these are client-side only screens.

---

## Models Required

None.

---

## Dependencies

```yaml
# No additional dependencies required
# Optional for future:
# lottie: ^2.7.0  # For animated illustrations (can add later)
```

---

## Acceptance Criteria

### Splash Screen
- [ ] Displays for ~2.5 seconds
- [ ] Logo animates in smoothly (scale + fade)
- [ ] Gradient glow effect visible behind logo
- [ ] Correctly routes to Home (if logged in)
- [ ] Correctly routes to Onboarding (if new user)
- [ ] Correctly routes to Login (if seen onboarding but not logged in)
- [ ] No flickering or jarring transitions

### Onboarding
- [ ] 4 pages swipeable horizontally
- [ ] Page indicator updates correctly
- [ ] Skip button visible on pages 1-3
- [ ] Skip button hidden on page 4
- [ ] Next button works on pages 1-3
- [ ] Get Started button appears on page 4
- [ ] Illustrations have placeholder with icon
- [ ] Text content is readable and well-spaced
- [ ] Page transitions are smooth
- [ ] Haptic feedback on interactions
- [ ] Onboarding state saved to SharedPrefs
- [ ] Navigates to Login after completion

---

## Testing Checklist

1. Fresh install → Should see Splash → Onboarding
2. Complete onboarding → Should see Login
3. Kill app, reopen → Should see Splash → Login (skips onboarding)
4. Login successfully → Kill app, reopen → Should see Splash → Home
5. Swipe through all onboarding pages
6. Use Next button through all pages
7. Tap Skip on page 2 → Should go to Login
8. Verify haptics on physical device
9. Test in both dark and light theme
10. Test on small screen (iPhone SE) and large screen (iPhone Pro Max)

---

## Visual Polish Checklist

- [ ] Splash gradient glow is subtle, not overwhelming
- [ ] Logo animation is smooth (60fps)
- [ ] Page transitions feel native
- [ ] Text hierarchy is clear
- [ ] Spacing feels balanced
- [ ] Buttons have proper touch feedback
- [ ] Page indicator animation is smooth
- [ ] Overall feel is "premium"

---

## Notes for Code Generator

1. **USE** `AppColors`, `AppTextStyles`, `AppSizes` from theme system
2. **USE** `AppButton` from shared components for buttons
3. **USE** `AppHaptics.feedback()` for all interactions
4. **USE** `AppAnimations.duration*` and `AppAnimations.curve*` for animations
5. **IMPLEMENT** staggered animations for page content entrance
6. **IMPLEMENT** floating animation on illustrations
7. **CREATE** reusable `IllustrationPlaceholder` widget
8. **CREATE** reusable `PageIndicator` widget
9. **ENSURE** splash checks auth state correctly
10. **ENSURE** onboarding saves state to SharedPrefs

---

## Existing Files to Update

### 1. routes.dart
Already has `/splash` and `/onboarding` routes - no changes needed.

### 2. app_router.dart  
Already has splash and onboarding routes configured - verify redirect logic matches the flow diagram.

### 3. shared_prefs.dart
Already has `hasSeenOnboarding()` and `setHasSeenOnboarding()` - no changes needed.

---

## Future Enhancements (Not in Scope)

- Replace placeholder icons with Lottie animations
- Replace placeholder containers with custom illustrations
- Add haptic patterns (complex vibration sequences)
- Add sound effects (optional)
- A/B test different onboarding copy

---

*These screens are the first impression of Anchor. They should feel polished, premium, and build excitement for what's to come.*
