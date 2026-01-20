# SHARED_COMPONENTS.md

## Feature: Shared Component Library

---

## Overview

A comprehensive library of reusable UI components that form the building blocks of the Anchor app. Every component is designed with dark-first theming, haptic feedback, smooth animations, and consistent styling. These components will be used across all features.

---

## Design Principles

- **Consistency**: Every button, card, input looks and behaves the same everywhere
- **Haptic-First**: User interactions are confirmed with tactile feedback
- **Animated**: Subtle motion brings the UI to life
- **Accessible**: Proper contrast, touch targets, semantic labels
- **Composable**: Components can be combined to build complex UIs

---

## File Structure

```
lib/shared/widgets/
├── buttons/
│   ├── app_button.dart
│   ├── app_icon_button.dart
│   └── app_text_button.dart
├── inputs/
│   ├── app_text_field.dart
│   └── app_search_bar.dart
├── cards/
│   ├── app_card.dart
│   └── app_list_tile.dart
├── feedback/
│   ├── app_loading_indicator.dart
│   ├── app_shimmer.dart
│   ├── app_empty_state.dart
│   └── app_error_state.dart
├── overlays/
│   ├── app_bottom_sheet.dart
│   └── app_dialog.dart
├── media/
│   ├── app_avatar.dart
│   └── app_cached_image.dart
├── misc/
│   ├── app_chip.dart
│   ├── app_divider.dart
│   ├── app_badge.dart
│   └── app_toast.dart
└── index.dart              // Barrel file exporting all widgets
```

---

## Component Specifications

---

### 1. AppButton

**File:** `lib/shared/widgets/buttons/app_button.dart`

A versatile button component with multiple variants, loading states, and haptic feedback.

#### Variants

| Variant | Background | Text Color | Use Case |
|---------|------------|------------|----------|
| `primary` | Gradient (purple→pink) | White | Main CTA |
| `secondary` | surface2 | textPrimary | Secondary actions |
| `outline` | Transparent | primary | Tertiary actions |
| `ghost` | Transparent | textSecondary | Subtle actions |
| `danger` | error | White | Destructive actions |

#### Props

```dart
class AppButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final AppButtonVariant variant;        // primary, secondary, outline, ghost, danger
  final AppButtonSize size;              // small (40.h), medium (48.h), large (56.h)
  final bool isLoading;
  final bool isEnabled;
  final bool isFullWidth;
  final IconData? leadingIcon;
  final IconData? trailingIcon;
  final double? width;
}
```

#### Sizes

| Size | Height | Font Size | Icon Size | Padding H |
|------|--------|-----------|-----------|-----------|
| `small` | 40.h | 14.sp | 18.r | 16.w |
| `medium` | 48.h | 16.sp | 20.r | 20.w |
| `large` | 56.h | 16.sp | 22.r | 24.w |

#### States

- **Default**: Normal appearance
- **Pressed**: Scale down to 0.97, darken background slightly
- **Disabled**: 50% opacity, no interaction
- **Loading**: Show CircularProgressIndicator, disable interaction

#### Animations

- Press: `transform scale(0.97)` with `duration.fast` (150ms)
- Release: `transform scale(1.0)` with `duration.fast`
- Loading spinner: Continuous rotation

#### Haptics

- `onTapDown`: `HapticType.light`
- `onSuccess` (if async completes): `HapticType.success`

#### Usage Example

```dart
// Primary CTA
AppButton(
  text: 'Save Anchor',
  onPressed: () => _handleSave(),
  variant: AppButtonVariant.primary,
  size: AppButtonSize.large,
  isFullWidth: true,
)

// With loading
AppButton(
  text: 'Saving...',
  onPressed: _handleSave,
  isLoading: state.isLoading,
)

// With icon
AppButton(
  text: 'Add Item',
  leadingIcon: Icons.add_rounded,
  variant: AppButtonVariant.secondary,
)

// Danger
AppButton(
  text: 'Delete',
  variant: AppButtonVariant.danger,
  leadingIcon: Icons.delete_outline_rounded,
)
```

---

### 2. AppIconButton

**File:** `lib/shared/widgets/buttons/app_icon_button.dart`

Circular icon button with multiple variants.

#### Variants

| Variant | Background | Icon Color |
|---------|------------|------------|
| `filled` | surface2 | textPrimary |
| `filledPrimary` | primary | white |
| `ghost` | transparent | textSecondary |
| `outline` | transparent + border | textPrimary |

#### Props

```dart
class AppIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onPressed;
  final AppIconButtonVariant variant;
  final double size;                     // Default: 44.r
  final double iconSize;                 // Default: 22.r
  final Color? backgroundColor;
  final Color? iconColor;
  final String? tooltip;
  final bool isEnabled;
}
```

#### Animations

- Press: Scale 0.9 with `duration.fast`
- Ink splash effect on tap

#### Haptics

- `onTap`: `HapticType.light`

#### Usage Example

```dart
// Back button
AppIconButton(
  icon: Icons.arrow_back_rounded,
  onPressed: () => context.goBack(),
  variant: AppIconButtonVariant.ghost,
)

// Action button
AppIconButton(
  icon: Icons.bookmark_outline_rounded,
  onPressed: _handleBookmark,
  variant: AppIconButtonVariant.filled,
)

// FAB style
AppIconButton(
  icon: Icons.add_rounded,
  onPressed: _handleAdd,
  variant: AppIconButtonVariant.filledPrimary,
  size: 56.r,
)
```

---

### 3. AppTextButton

**File:** `lib/shared/widgets/buttons/app_text_button.dart`

Simple text-only button for inline actions.

#### Props

```dart
class AppTextButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final Color? color;                    // Default: primary
  final double? fontSize;                // Default: 14.sp
  final FontWeight? fontWeight;          // Default: w600
  final IconData? leadingIcon;
  final IconData? trailingIcon;
  final bool underline;
}
```

#### Usage Example

```dart
AppTextButton(
  text: 'Forgot Password?',
  onPressed: _handleForgotPassword,
)

AppTextButton(
  text: 'See All',
  trailingIcon: Icons.arrow_forward_rounded,
  onPressed: _handleSeeAll,
)
```

---

### 4. AppTextField

**File:** `lib/shared/widgets/inputs/app_text_field.dart`

Text input with floating label, validation, and icons.

#### Props

```dart
class AppTextField extends StatelessWidget {
  final TextEditingController? controller;
  final String? label;
  final String? hint;
  final String? errorText;
  final String? helperText;
  final bool obscureText;
  final bool enabled;
  final bool autofocus;
  final bool readOnly;
  final int maxLines;
  final int? maxLength;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final TextCapitalization textCapitalization;
  final List<TextInputFormatter>? inputFormatters;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final VoidCallback? onTap;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final FormFieldValidator<String>? validator;
  final FocusNode? focusNode;
  final bool showCounter;
}
```

#### Visual States

| State | Border Color | Label Color | Background |
|-------|--------------|-------------|------------|
| Default | border | textTertiary | surface1 |
| Focused | primary | primary | surface1 |
| Error | error | error | surface1 |
| Disabled | border (50%) | textTertiary (50%) | surface2 |

#### Animations

- Focus: Border color transition with `duration.fast`
- Label: Animate up/down when focus changes
- Error: Shake animation (3 oscillations) when error appears

#### Haptics

- `onFocus`: `HapticType.selection`
- `onError`: `HapticType.error`

#### Usage Example

```dart
// Basic
AppTextField(
  controller: _emailController,
  label: 'Email',
  hint: 'Enter your email',
  keyboardType: TextInputType.emailAddress,
  validator: Validators.email,
)

// Password with toggle
AppTextField(
  controller: _passwordController,
  label: 'Password',
  obscureText: _obscurePassword,
  suffixIcon: AppIconButton(
    icon: _obscurePassword ? Icons.visibility_off : Icons.visibility,
    onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
    variant: AppIconButtonVariant.ghost,
  ),
)

// Multiline
AppTextField(
  controller: _descriptionController,
  label: 'Description',
  hint: 'What is this anchor about?',
  maxLines: 4,
  maxLength: 500,
  showCounter: true,
)
```

---

### 5. AppSearchBar

**File:** `lib/shared/widgets/inputs/app_search_bar.dart`

Specialized search input with clear button and loading state.

#### Props

```dart
class AppSearchBar extends StatelessWidget {
  final TextEditingController? controller;
  final String hint;                     // Default: 'Search...'
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final VoidCallback? onClear;
  final bool isLoading;
  final bool autofocus;
  final FocusNode? focusNode;
}
```

#### Features

- Leading search icon (magnifying glass)
- Trailing clear button (appears when text is not empty)
- Loading indicator replaces clear button when `isLoading`
- Debounced `onChanged` (300ms) built-in

#### Usage Example

```dart
AppSearchBar(
  controller: _searchController,
  hint: 'Search anchors, users, tags...',
  onChanged: (query) => ref.read(searchProvider.notifier).search(query),
  onClear: () => _searchController.clear(),
  isLoading: searchState.isLoading,
)
```

---

### 6. AppCard

**File:** `lib/shared/widgets/cards/app_card.dart`

Base card component with press states and elevation.

#### Props

```dart
class AppCard extends StatelessWidget {
  final Widget child;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final EdgeInsets? padding;
  final EdgeInsets? margin;
  final Color? backgroundColor;          // Default: surface1
  final double? borderRadius;            // Default: radius.md (12.r)
  final Border? border;
  final List<BoxShadow>? shadows;        // Light theme only
  final bool isEnabled;
}
```

#### States

- **Default**: `surface1` background
- **Pressed**: `surfaceHover` background with scale 0.98
- **Disabled**: 50% opacity

#### Animations

- Press: `duration.fast` scale + color transition
- Ink ripple effect

#### Haptics

- `onTap`: `HapticType.light`
- `onLongPress`: `HapticType.medium`

#### Usage Example

```dart
AppCard(
  onTap: () => _handleCardTap(),
  padding: EdgeInsets.all(16.r),
  child: Column(
    children: [
      Text('Card Title', style: AppTextStyles.titleMedium),
      SizedBox(height: 8.h),
      Text('Card content goes here', style: AppTextStyles.bodyMedium),
    ],
  ),
)
```

---

### 7. AppListTile

**File:** `lib/shared/widgets/cards/app_list_tile.dart`

Consistent list item with leading, title, subtitle, and trailing.

#### Props

```dart
class AppListTile extends StatelessWidget {
  final Widget? leading;
  final String title;
  final String? subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final EdgeInsets? padding;
  final bool showDivider;
  final bool isEnabled;
  final bool isSelected;
}
```

#### Layout

```
┌─────────────────────────────────────────────────────────┐
│  [Leading]  Title                            [Trailing] │
│             Subtitle (optional)                         │
├─────────────────────────────────────────────────────────┤  ← Divider (optional)
```

#### Padding

- Default: `EdgeInsets.symmetric(horizontal: 20.w, vertical: 14.h)`

#### States

- Selected: `primary` background with 10% opacity

#### Haptics

- `onTap`: `HapticType.selection`

#### Usage Example

```dart
AppListTile(
  leading: AppAvatar(imageUrl: user.profilePicture, name: user.displayName),
  title: user.displayName,
  subtitle: '@${user.username}',
  trailing: AppButton(
    text: 'Follow',
    variant: AppButtonVariant.outline,
    size: AppButtonSize.small,
  ),
  onTap: () => context.goToUserProfile(user.id),
)
```

---

### 8. AppAvatar

**File:** `lib/shared/widgets/media/app_avatar.dart`

User avatar with image, fallback initials, and online indicator.

#### Props

```dart
class AppAvatar extends StatelessWidget {
  final String? imageUrl;
  final String? name;                    // For initials fallback
  final double size;                     // Default: 44.r
  final bool showOnlineIndicator;
  final bool isOnline;
  final VoidCallback? onTap;
  final Color? backgroundColor;          // Default: surface2
  final String? heroTag;                 // For hero animations
}
```

#### Sizes

| Size Name | Value | Use Case |
|-----------|-------|----------|
| `xs` | 28.r | Inline mentions |
| `sm` | 36.r | List items compact |
| `md` | 44.r | List items default |
| `lg` | 64.r | Profile headers |
| `xl` | 88.r | Profile pages |
| `xxl` | 120.r | Edit profile |

#### Features

- Circular shape
- Image loading with fade-in animation
- Fallback: First letter(s) of name on gradient background
- Optional green dot for online status (positioned bottom-right)

#### Usage Example

```dart
// With image
AppAvatar(
  imageUrl: user.profilePictureUrl,
  name: user.displayName,
  size: 44.r,
)

// Profile header
AppAvatar(
  imageUrl: user.profilePictureUrl,
  name: user.displayName,
  size: 88.r,
  onTap: () => _handleChangePhoto(),
  heroTag: 'profile-avatar',
)

// With online indicator
AppAvatar(
  imageUrl: user.profilePictureUrl,
  name: user.displayName,
  showOnlineIndicator: true,
  isOnline: user.isOnline,
)
```

---

### 9. AppCachedImage

**File:** `lib/shared/widgets/media/app_cached_image.dart`

Cached network image with loading shimmer and error state.

#### Props

```dart
class AppCachedImage extends StatelessWidget {
  final String imageUrl;
  final double? width;
  final double? height;
  final BoxFit fit;                      // Default: BoxFit.cover
  final double? borderRadius;
  final Widget? placeholder;             // Default: shimmer
  final Widget? errorWidget;             // Default: icon placeholder
  final String? heroTag;
}
```

#### Features

- Uses `cached_network_image` package
- Shimmer loading placeholder
- Error state with broken image icon
- Fade-in animation on load (300ms)
- Optional hero animation support

#### Usage Example

```dart
AppCachedImage(
  imageUrl: anchor.coverImageUrl,
  width: double.infinity,
  height: 200.h,
  borderRadius: 12.r,
)
```

---

### 10. AppChip

**File:** `lib/shared/widgets/misc/app_chip.dart`

Small labeled element for tags, filters, and selections.

#### Variants

| Variant | Background | Border | Use Case |
|---------|------------|--------|----------|
| `filled` | surface2 | none | Tags display |
| `outline` | transparent | border | Filter options |
| `selected` | primary (15%) | primary | Active selection |

#### Props

```dart
class AppChip extends StatelessWidget {
  final String label;
  final AppChipVariant variant;
  final VoidCallback? onTap;
  final VoidCallback? onDelete;          // Shows X icon if provided
  final IconData? leadingIcon;
  final bool isSelected;
  final bool isEnabled;
}
```

#### Sizes

- Height: 32.h
- Padding: `EdgeInsets.symmetric(horizontal: 12.w)`
- Font: `labelSmall` (12.sp, weight 500)
- Border radius: `radius.full` (pill shape)

#### Haptics

- `onTap`: `HapticType.selection`
- `onDelete`: `HapticType.light`

#### Usage Example

```dart
// Tag display
AppChip(label: 'flutter')

// Selectable filter
AppChip(
  label: 'Images',
  variant: isSelected ? AppChipVariant.selected : AppChipVariant.outline,
  onTap: () => _toggleFilter('images'),
  isSelected: isSelected,
)

// Removable
AppChip(
  label: 'design',
  onDelete: () => _removeTag('design'),
)
```

---

### 11. AppBadge

**File:** `lib/shared/widgets/misc/app_badge.dart`

Small indicator for counts and status.

#### Variants

| Variant | Background | Text Color |
|---------|------------|------------|
| `primary` | primary | white |
| `error` | error | white |
| `success` | success | white |
| `neutral` | surface3 | textPrimary |

#### Props

```dart
class AppBadge extends StatelessWidget {
  final String? text;                    // If null, shows dot only
  final AppBadgeVariant variant;
  final double? size;                    // For dot variant
}
```

#### Sizes

- Dot only: 8.r diameter
- With text: min-width 18.r, height 18.r, padding 4.w horizontal
- Font: 10.sp, weight 600

#### Usage Example

```dart
// Notification count
Stack(
  children: [
    Icon(Icons.notifications_outlined),
    Positioned(
      right: 0,
      top: 0,
      child: AppBadge(text: '5', variant: AppBadgeVariant.error),
    ),
  ],
)

// Unread dot
AppBadge(variant: AppBadgeVariant.primary)  // Just a dot

// Status
AppBadge(text: 'NEW', variant: AppBadgeVariant.success)
```

---

### 12. AppDivider

**File:** `lib/shared/widgets/misc/app_divider.dart`

Themed horizontal or vertical divider.

#### Props

```dart
class AppDivider extends StatelessWidget {
  final bool isVertical;
  final double? thickness;               // Default: 1
  final double? indent;                  // Left/top indent
  final double? endIndent;               // Right/bottom indent
  final Color? color;                    // Default: divider
  final double? height;                  // For horizontal (spacing)
  final double? width;                   // For vertical (spacing)
}
```

#### Usage Example

```dart
// Simple
AppDivider()

// With indent (like in lists)
AppDivider(indent: 72.w)  // After avatar + padding

// Vertical in row
Row(
  children: [
    Text('Item 1'),
    AppDivider(isVertical: true, height: 24.h),
    Text('Item 2'),
  ],
)
```

---

### 13. AppBottomSheet

**File:** `lib/shared/widgets/overlays/app_bottom_sheet.dart`

Modal bottom sheet with handle, title, and content.

#### Props

```dart
class AppBottomSheet extends StatelessWidget {
  final String? title;
  final Widget child;
  final List<Widget>? actions;           // Bottom action buttons
  final bool showHandle;                 // Default: true
  final bool showCloseButton;            // Default: false
  final bool isDismissible;              // Default: true
  final double? maxHeight;               // Default: 90% of screen
  final EdgeInsets? padding;
}

// Helper method
static Future<T?> show<T>({
  required BuildContext context,
  required Widget child,
  String? title,
  bool isDismissible = true,
});
```

#### Visual Structure

```
┌─────────────────────────────────────┐
│              ━━━━━                  │  ← Handle (40.w x 4.h, surface3)
│                                     │
│  Title (optional)           [X]     │  ← Header with optional close
├─────────────────────────────────────┤
│                                     │
│           Content Area              │
│                                     │
├─────────────────────────────────────┤
│  [Secondary]            [Primary]   │  ← Actions (optional)
└─────────────────────────────────────┘
```

#### Animations

- Enter: Slide up from bottom with `duration.normal` + `Curves.easeOutCubic`
- Exit: Slide down with `duration.fast`
- Background: Fade in `overlay` color

#### Haptics

- `onOpen`: `HapticType.medium`
- `onClose`: `HapticType.light`

#### Usage Example

```dart
// Show bottom sheet
await AppBottomSheet.show(
  context: context,
  title: 'Add Item',
  child: Column(
    children: [
      AppListTile(title: 'URL', leading: Icon(Icons.link), onTap: _addUrl),
      AppListTile(title: 'Image', leading: Icon(Icons.image), onTap: _addImage),
      AppListTile(title: 'Text', leading: Icon(Icons.text_fields), onTap: _addText),
    ],
  ),
);
```

---

### 14. AppDialog

**File:** `lib/shared/widgets/overlays/app_dialog.dart`

Confirmation and alert dialog.

#### Props

```dart
class AppDialog extends StatelessWidget {
  final String title;
  final String? message;
  final Widget? content;                 // Custom content (overrides message)
  final String confirmText;              // Default: 'Confirm'
  final String? cancelText;              // Default: 'Cancel' (null = no cancel button)
  final AppButtonVariant confirmVariant; // Default: primary
  final bool isDismissible;              // Default: true
  final VoidCallback? onConfirm;
  final VoidCallback? onCancel;
}

// Helper methods
static Future<bool?> confirm({...});
static Future<void> alert({...});
```

#### Visual Structure

```
┌────────────────────────────────────┐
│                                    │
│  Title                             │
│                                    │
│  Message or custom content         │
│                                    │
│  ┌──────────┐  ┌──────────────┐   │
│  │  Cancel  │  │   Confirm    │   │
│  └──────────┘  └──────────────┘   │
└────────────────────────────────────┘
```

- Border radius: `radius.lg` (16.r)
- Background: `surface2`
- Padding: 24.r

#### Animations

- Enter: Scale from 0.9 to 1.0 + fade in with `duration.normal`
- Exit: Fade out with `duration.fast`

#### Haptics

- Confirm (danger): `HapticType.warning`
- Confirm (normal): `HapticType.medium`
- Cancel: `HapticType.light`

#### Usage Example

```dart
// Confirm delete
final confirmed = await AppDialog.confirm(
  context: context,
  title: 'Delete Anchor?',
  message: 'This action cannot be undone.',
  confirmText: 'Delete',
  confirmVariant: AppButtonVariant.danger,
);

if (confirmed == true) {
  await _handleDelete();
}

// Simple alert
await AppDialog.alert(
  context: context,
  title: 'Success!',
  message: 'Your anchor has been created.',
);
```

---

### 15. AppLoadingIndicator

**File:** `lib/shared/widgets/feedback/app_loading_indicator.dart`

Loading spinner with optional message.

#### Props

```dart
class AppLoadingIndicator extends StatelessWidget {
  final String? message;
  final double size;                     // Default: 32.r
  final Color? color;                    // Default: primary
  final double strokeWidth;              // Default: 3
}
```

#### Variants

- **Spinner only**: Just the CircularProgressIndicator
- **With message**: Spinner + text below
- **Full screen**: Centered in screen with overlay

#### Usage Example

```dart
// Inline
AppLoadingIndicator(size: 24.r)

// With message
AppLoadingIndicator(message: 'Loading anchors...')

// Full screen overlay
Stack(
  children: [
    MainContent(),
    if (isLoading) AppLoadingIndicator.fullScreen(message: 'Saving...'),
  ],
)
```

---

### 16. AppShimmer

**File:** `lib/shared/widgets/feedback/app_shimmer.dart`

Shimmer loading placeholder for content.

#### Props

```dart
class AppShimmer extends StatelessWidget {
  final double width;
  final double height;
  final double? borderRadius;            // Default: radius.sm (8.r)
  final ShimmerShape shape;              // rectangle, circle
}

// Pre-built shimmer layouts
class AppShimmerLayouts {
  static Widget listTile();              // Avatar + 2 lines
  static Widget card();                  // Full card placeholder
  static Widget avatar({double size});   // Circular avatar
  static Widget text({double width});    // Single line text
}
```

#### Animation

- Gradient sweep from left to right
- Duration: 1500ms
- Colors: `surface2` → `surface3` → `surface2`

#### Usage Example

```dart
// Custom shimmer
AppShimmer(width: 200.w, height: 20.h)

// List loading
ListView.builder(
  itemCount: 5,
  itemBuilder: (_, __) => AppShimmerLayouts.listTile(),
)

// Card loading
AppShimmerLayouts.card()
```

---

### 17. AppEmptyState

**File:** `lib/shared/widgets/feedback/app_empty_state.dart`

Empty state placeholder with icon, title, message, and optional action.

#### Props

```dart
class AppEmptyState extends StatelessWidget {
  final IconData? icon;
  final String? illustrationAsset;       // SVG or image asset
  final String title;
  final String? message;
  final String? actionText;
  final VoidCallback? onAction;
}
```

#### Visual Structure

```
         ┌─────────┐
         │  Icon   │          64.r, textTertiary
         └─────────┘
              │
         ───────────
           Title               headlineSmall
         ───────────
         
         Message text          bodyMedium, textSecondary
         goes here
         
         ┌─────────────┐
         │   Action    │       AppButton (optional)
         └─────────────┘
```

#### Usage Example

```dart
AppEmptyState(
  icon: Icons.anchor_outlined,
  title: 'No anchors yet',
  message: 'Create your first anchor to start saving links and ideas.',
  actionText: 'Create Anchor',
  onAction: () => _handleCreateAnchor(),
)
```

---

### 18. AppErrorState

**File:** `lib/shared/widgets/feedback/app_error_state.dart`

Error state with retry option.

#### Props

```dart
class AppErrorState extends StatelessWidget {
  final String? title;                   // Default: 'Something went wrong'
  final String? message;
  final VoidCallback? onRetry;
  final String retryText;                // Default: 'Try Again'
}
```

#### Visual Structure

Same as EmptyState but with error icon and colors.

#### Usage Example

```dart
AppErrorState(
  message: 'Failed to load anchors. Check your connection.',
  onRetry: () => ref.invalidate(anchorsProvider),
)
```

---

### 19. AppToast

**File:** `lib/shared/widgets/misc/app_toast.dart`

In-app toast notification (alternative to snackbar).

#### Props

```dart
class AppToast {
  static void show({
    required BuildContext context,
    required String message,
    AppToastVariant variant,             // success, error, warning, info
    Duration duration,                   // Default: 3 seconds
    VoidCallback? onTap,
    String? actionText,
  });
}
```

#### Variants

| Variant | Icon | Background |
|---------|------|------------|
| `success` | check_circle | successSoft |
| `error` | error | errorSoft |
| `warning` | warning | warningSoft |
| `info` | info | infoSoft |

#### Animation

- Enter: Slide down from top + fade in
- Exit: Fade out + slide up
- Duration: `duration.normal`

#### Haptics

- `success`: `HapticType.success`
- `error`: `HapticType.error`
- `warning`: `HapticType.warning`
- `info`: `HapticType.light`

#### Usage Example

```dart
AppToast.show(
  context: context,
  message: 'Anchor saved successfully!',
  variant: AppToastVariant.success,
);
```

---

## Barrel File

**File:** `lib/shared/widgets/index.dart`

```dart
// Buttons
export 'buttons/app_button.dart';
export 'buttons/app_icon_button.dart';
export 'buttons/app_text_button.dart';

// Inputs
export 'inputs/app_text_field.dart';
export 'inputs/app_search_bar.dart';

// Cards
export 'cards/app_card.dart';
export 'cards/app_list_tile.dart';

// Feedback
export 'feedback/app_loading_indicator.dart';
export 'feedback/app_shimmer.dart';
export 'feedback/app_empty_state.dart';
export 'feedback/app_error_state.dart';

// Overlays
export 'overlays/app_bottom_sheet.dart';
export 'overlays/app_dialog.dart';

// Media
export 'media/app_avatar.dart';
export 'media/app_cached_image.dart';

// Misc
export 'misc/app_chip.dart';
export 'misc/app_divider.dart';
export 'misc/app_badge.dart';
export 'misc/app_toast.dart';
```

---

## Dependencies Required

```yaml
dependencies:
  cached_network_image: ^3.3.1    # For AppCachedImage
  shimmer: ^3.0.0                  # For AppShimmer
```

---

## Implementation Requirements

### 1. All Components Must:

- Use `AppColors` for all colors (no hardcoded values)
- Use `AppTextStyles` for all typography
- Use `AppSizes` and ScreenUtil for all dimensions
- Include haptic feedback on interactions
- Support disabled states where applicable
- Be `const` constructible where possible

### 2. Animation Guidelines:

- Use `AppAnimations.duration` constants
- Use `AppAnimations.curves` constants
- Prefer `AnimatedContainer` and `AnimatedOpacity` for simple transitions
- Use `AnimationController` only for complex sequences

### 3. Accessibility:

- All interactive elements must have minimum 44x44 touch target
- Include `Semantics` labels where needed
- Ensure color contrast meets WCAG AA standards

---

## Acceptance Criteria

- [ ] All 19 components implemented
- [ ] Each component uses theme colors (dark/light support)
- [ ] All text uses `AppTextStyles`
- [ ] All dimensions use ScreenUtil (`.r`, `.sp`, `.w`, `.h`)
- [ ] Haptic feedback works on physical device
- [ ] Animations are smooth (60fps)
- [ ] Loading states work correctly
- [ ] Error states display properly
- [ ] Components are exported via barrel file
- [ ] No hardcoded colors, sizes, or text styles

---

## Testing Checklist

1. Test each button variant (primary, secondary, outline, ghost, danger)
2. Test button loading states
3. Test text field validation and error display
4. Test avatar with image, without image (initials), and broken image
5. Test bottom sheet open/close animations
6. Test dialog confirm/cancel flows
7. Test shimmer animation smoothness
8. Test empty and error states display
9. Test all components in both dark and light themes
10. Test haptics on physical device

---

## Notes for Code Generator

1. **IMPORT** from theme: `import 'package:pod/core/theme/app_colors.dart'` etc.
2. **IMPORT** haptics: `import 'package:pod/core/utils/haptics.dart'`
3. **USE** `AppHaptics.feedback(HapticType.xxx)` for all interactions
4. **CREATE** barrel file `index.dart` to export all widgets
5. **FOLLOW** the exact file structure specified
6. **REMOVE** existing `app_button.dart` and `app_text_field.dart` in `lib/shared/widgets/` - replace with new versions in proper subfolders

---

## Existing Files to Update/Remove

### Remove (will be replaced):
- `lib/shared/widgets/app_button.dart`
- `lib/shared/widgets/app_text_field.dart`

### These components replace the old ones with enhanced versions in the new folder structure.

---

*This component library provides the foundation for building all screens in the Anchor app. Use these components consistently across all features.*
