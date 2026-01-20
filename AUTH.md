# AUTH.md

## Feature: Authentication Flow

---

## Overview

A complete authentication system with a premium login screen, Google Sign-In integration, and username setup flow for new users. The auth flow handles token management, session persistence, and proper navigation based on user state.

---

## User Stories

- As a new user, I can sign in with my Google account
- As a new user, I must set a unique username before accessing the app
- As a returning user, I am automatically logged in if my session is valid
- As a user, I see clear loading and error states during authentication
- As a user, I feel the auth flow is fast, secure, and premium

---

## API Endpoints Used

| Endpoint | Method | Purpose |
|----------|--------|---------|
| `/auth/google` | POST | Authenticate with Google ID token |
| `/auth/dev-login` | POST | Development login (dev only) |
| `/auth/username` | PATCH | Set username (one-time) |
| `/auth/username/check` | GET | Check username availability |
| `/auth/refresh` | POST | Refresh access token |
| `/auth/logout` | POST | Logout and revoke token |
| `/users/me` | GET | Get current user profile |

---

## Screens

### 1. Login Screen
### 2. Username Setup Screen

---

## Screen Specifications

---

### 1. Login Screen

**File:** `lib/features/auth/screens/login_screen.dart`

#### Visual Layout

```
┌─────────────────────────────────────────┐
│                                         │
│                                         │
│                                         │
│          ┌─────────────────┐            │
│          │                 │            │
│          │    ⚓ LOGO      │            │  ← Animated logo (from splash)
│          │                 │            │
│          └─────────────────┘            │
│                                         │
│              Anchor                     │  ← App name (gradient text)
│                                         │
│      Your digital collection box        │  ← Tagline (textSecondary)
│                                         │
│                                         │
│                                         │
│                                         │
│   ┌─────────────────────────────────┐   │
│   │  [G]  Continue with Google      │   │  ← Google Sign-In button
│   └─────────────────────────────────┘   │
│                                         │
│                                         │
│      By continuing, you agree to        │  ← Legal text (caption)
│      our Terms & Privacy Policy         │
│                                         │
│                                         │
│   ┌─────────────────────────────────┐   │  ← Dev login (DEBUG only)
│   │      Dev Login (Debug)          │   │
│   └─────────────────────────────────┘   │
│                                         │
└─────────────────────────────────────────┘

Background: background (#050505)
Subtle gradient glow behind logo (like splash)
```

#### Components

**Logo Section:**
```dart
// Reuse IllustrationPlaceholder or create dedicated AuthLogo widget
Container(
  width: 100.r,
  height: 100.r,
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
    size: 56.r,
    color: AppColors.white,
  ),
)
```

**App Name with Gradient:**
```dart
ShaderMask(
  shaderCallback: (bounds) => AppGradients.primaryHorizontal.createShader(bounds),
  child: Text(
    'Anchor',
    style: AppTextStyles.displaySmall.copyWith(
      color: Colors.white,
      fontWeight: FontWeight.w700,
    ),
  ),
)
```

**Google Sign-In Button:**
```dart
// Custom styled button (not default Google button)
Container(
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
      onTap: isLoading ? null : _handleGoogleSignIn,
      borderRadius: BorderRadius.circular(12.r),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Google "G" logo (use asset or icon)
          Image.asset('assets/icons/google_logo.png', width: 24.r, height: 24.r),
          // OR use placeholder:
          // Container with "G" text styled
          SizedBox(width: 12.w),
          Text(
            'Continue with Google',
            style: AppTextStyles.labelLarge.copyWith(
              color: AppColors.textPrimary,
            ),
          ),
        ],
      ),
    ),
  ),
)
```

**Google Logo Placeholder:**
```dart
// If no asset available, use this placeholder
Container(
  width: 24.r,
  height: 24.r,
  decoration: BoxDecoration(
    color: AppColors.white,
    borderRadius: BorderRadius.circular(4.r),
  ),
  child: Center(
    child: Text(
      'G',
      style: TextStyle(
        fontSize: 16.sp,
        fontWeight: FontWeight.w700,
        color: Color(0xFF4285F4),  // Google Blue
      ),
    ),
  ),
)
```

**Legal Text:**
```dart
Text.rich(
  TextSpan(
    text: 'By continuing, you agree to our ',
    style: AppTextStyles.caption.copyWith(color: AppColors.textTertiary),
    children: [
      TextSpan(
        text: 'Terms',
        style: AppTextStyles.caption.copyWith(
          color: AppColors.primary,
          decoration: TextDecoration.underline,
        ),
        recognizer: TapGestureRecognizer()..onTap = _openTerms,
      ),
      TextSpan(text: ' & '),
      TextSpan(
        text: 'Privacy Policy',
        style: AppTextStyles.caption.copyWith(
          color: AppColors.primary,
          decoration: TextDecoration.underline,
        ),
        recognizer: TapGestureRecognizer()..onTap = _openPrivacy,
      ),
    ],
  ),
  textAlign: TextAlign.center,
)
```

**Dev Login Button (Debug Only):**
```dart
if (AppConfig.isDebug) ...[
  SizedBox(height: 24.h),
  AppButton(
    text: 'Dev Login (Debug)',
    variant: AppButtonVariant.ghost,
    onPressed: _handleDevLogin,
  ),
]
```

#### Loading State

When Google Sign-In is in progress:
- Google button shows loading spinner
- Button is disabled
- Subtle pulse animation on logo (optional)

```dart
// Inside Google button
isLoading
    ? SizedBox(
        width: 24.r,
        height: 24.r,
        child: CircularProgressIndicator(
          strokeWidth: 2.5,
          color: AppColors.textPrimary,
        ),
      )
    : Row(/* normal content */)
```

#### Error Handling

```dart
ref.listen(authControllerProvider, (prev, next) {
  next.whenOrNull(
    error: (error, _) {
      AppHaptics.feedback(HapticType.error);
      
      String message = 'Sign in failed. Please try again.';
      if (error.toString().contains('canceled')) {
        message = 'Sign in was cancelled.';
      } else if (error.toString().contains('network')) {
        message = 'No internet connection.';
      }
      
      AppSnackBar.error(context, message);
    },
  );
});
```

#### Navigation After Login

```dart
ref.listen(authControllerProvider, (prev, next) {
  next.whenOrNull(
    data: (authResult) {
      if (authResult != null) {
        AppHaptics.feedback(HapticType.success);
        
        if (authResult.requiresUsername) {
          context.go(Routes.setUsername);
        } else {
          context.go(Routes.home);
        }
      }
    },
  );
});
```

#### Haptics

- Google button tap: `HapticType.light`
- Sign-in success: `HapticType.success`
- Sign-in error: `HapticType.error`
- Dev login tap: `HapticType.light`

#### Animations

- Logo: Subtle float animation (same as onboarding)
- Button press: Scale 0.98 with `duration.fast`
- Page enter: Fade in with `duration.normal`

---

### 2. Username Setup Screen

**File:** `lib/features/auth/screens/username_setup_screen.dart`

#### Visual Layout

```
┌─────────────────────────────────────────┐
│                                         │
│  ←  (back - optional, logout action)    │
│                                         │
│                                         │
│         Choose your username            │  ← Title (headlineMedium)
│                                         │
│     This is how others will find        │  ← Subtitle (bodyMedium, textSecondary)
│     and mention you on Anchor           │
│                                         │
│                                         │
│   ┌─────────────────────────────────┐   │
│   │  @  │  username                 │   │  ← Username input with @ prefix
│   └─────────────────────────────────┘   │
│         ✓ Username is available         │  ← Availability indicator
│                                         │
│   • 3-20 characters                     │  ← Requirements list
│   • Letters, numbers, underscores       │
│   • Cannot be changed later             │  ← Warning (textTertiary)
│                                         │
│                                         │
│                                         │
│                                         │
│   ┌─────────────────────────────────┐   │
│   │        Continue                 │   │  ← Primary button (gradient)
│   └─────────────────────────────────┘   │
│                                         │
└─────────────────────────────────────────┘
```

#### Username Input Field

```dart
// Custom text field with @ prefix
Container(
  decoration: BoxDecoration(
    color: AppColors.surface1,
    borderRadius: BorderRadius.circular(12.r),
    border: Border.all(
      color: _getBorderColor(),  // Changes based on state
      width: _isFocused ? 2 : 1,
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
          controller: _usernameController,
          focusNode: _focusNode,
          style: AppTextStyles.bodyLarge,
          decoration: InputDecoration(
            hintText: 'username',
            hintStyle: AppTextStyles.bodyLarge.copyWith(
              color: AppColors.textTertiary,
            ),
            border: InputBorder.none,
            contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 16.h),
          ),
          inputFormatters: [
            FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z0-9_]')),
            LengthLimitingTextInputFormatter(20),
            // Convert to lowercase
            TextInputFormatter.withFunction((oldValue, newValue) {
              return newValue.copyWith(text: newValue.text.toLowerCase());
            }),
          ],
          onChanged: _onUsernameChanged,
        ),
      ),
      // Status indicator
      Padding(
        padding: EdgeInsets.only(right: 12.w),
        child: _buildStatusIndicator(),
      ),
    ],
  ),
)
```

#### Status Indicator Widget

```dart
Widget _buildStatusIndicator() {
  if (_isChecking) {
    return SizedBox(
      width: 20.r,
      height: 20.r,
      child: CircularProgressIndicator(
        strokeWidth: 2,
        color: AppColors.textTertiary,
      ),
    );
  }
  
  if (_username.isEmpty) {
    return SizedBox.shrink();
  }
  
  if (_isAvailable == true) {
    return Icon(
      Icons.check_circle_rounded,
      color: AppColors.success,
      size: 20.r,
    );
  }
  
  if (_isAvailable == false) {
    return Icon(
      Icons.cancel_rounded,
      color: AppColors.error,
      size: 20.r,
    );
  }
  
  return SizedBox.shrink();
}
```

#### Availability Message

```dart
Widget _buildAvailabilityMessage() {
  if (_username.isEmpty) return SizedBox.shrink();
  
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
  
  return SizedBox.shrink();
}
```

#### Username Validation (Client-side)

```dart
String? _validateUsername(String username) {
  if (username.isEmpty) {
    return null;  // No error for empty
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
```

#### Debounced Availability Check

```dart
Timer? _debounceTimer;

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
    final isAvailable = await ref
        .read(authRepositoryProvider)
        .checkUsernameAvailability(username);
    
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
```

#### Submit Handler

```dart
Future<void> _handleSubmit() async {
  if (_validationError != null || _isAvailable != true) {
    AppHaptics.feedback(HapticType.error);
    return;
  }
  
  AppHaptics.feedback(HapticType.light);
  
  await ref.read(authControllerProvider.notifier).setUsername(_username);
}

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
      AppSnackBar.error(context, 'Failed to set username. Please try again.');
    },
  );
});
```

#### Requirements List

```dart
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

class _RequirementItem extends StatelessWidget {
  final String text;
  final bool isMet;
  final bool isActive;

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
```

#### Haptics

- Input focus: `HapticType.selection`
- Availability check complete: `HapticType.success` or `HapticType.warning`
- Submit tap: `HapticType.light`
- Submit success: `HapticType.success`
- Validation error: `HapticType.error`

#### Animations

- Status indicator: Fade in/out with `duration.fast`
- Requirement checkmarks: Scale + color transition
- Button enabled state: Opacity transition

---

## File Structure

```
lib/features/auth/
├── models/
│   ├── auth_result.dart
│   └── user_model.dart
├── repositories/
│   └── auth_repository.dart
├── controllers/
│   └── auth_controller.dart
├── screens/
│   ├── login_screen.dart
│   └── username_setup_screen.dart
└── widgets/
    ├── google_sign_in_button.dart
    ├── username_input.dart
    └── auth_logo.dart
```

---

## Models

### AuthResult

```dart
// lib/features/auth/models/auth_result.dart

class AuthResult {
  final UserModel user;
  final String accessToken;
  final String refreshToken;
  final bool isNewUser;
  final bool requiresUsername;

  const AuthResult({
    required this.user,
    required this.accessToken,
    required this.refreshToken,
    this.isNewUser = false,
    this.requiresUsername = false,
  });

  factory AuthResult.fromJson(Map<String, dynamic> json) {
    return AuthResult(
      user: UserModel.fromJson(json['user']),
      accessToken: json['accessToken'] ?? json['token'],
      refreshToken: json['refreshToken'],
      isNewUser: json['isNewUser'] ?? false,
      requiresUsername: json['requiresUsername'] ?? false,
    );
  }
}
```

### UserModel

```dart
// lib/features/auth/models/user_model.dart

class UserModel {
  final String id;
  final String? googleId;
  final String email;
  final String? username;
  final String displayName;
  final String? bio;
  final String? profilePictureUrl;
  final String? coverImageUrl;
  final int followerCount;
  final int followingCount;
  final int anchorCount;
  final bool isVerified;
  final DateTime? joinedAt;
  final DateTime createdAt;
  final DateTime updatedAt;

  const UserModel({
    required this.id,
    this.googleId,
    required this.email,
    this.username,
    required this.displayName,
    this.bio,
    this.profilePictureUrl,
    this.coverImageUrl,
    this.followerCount = 0,
    this.followingCount = 0,
    this.anchorCount = 0,
    this.isVerified = false,
    this.joinedAt,
    required this.createdAt,
    required this.updatedAt,
  });

  bool get hasUsername => username != null && username!.isNotEmpty;

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] ?? json['_id'],
      googleId: json['googleId'],
      email: json['email'],
      username: json['username'],
      displayName: json['displayName'],
      bio: json['bio'],
      profilePictureUrl: json['profilePictureUrl'],
      coverImageUrl: json['coverImageUrl'],
      followerCount: json['followerCount'] ?? 0,
      followingCount: json['followingCount'] ?? 0,
      anchorCount: json['anchorCount'] ?? 0,
      isVerified: json['isVerified'] ?? false,
      joinedAt: json['joinedAt'] != null ? DateTime.parse(json['joinedAt']) : null,
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'googleId': googleId,
    'email': email,
    'username': username,
    'displayName': displayName,
    'bio': bio,
    'profilePictureUrl': profilePictureUrl,
    'coverImageUrl': coverImageUrl,
    'followerCount': followerCount,
    'followingCount': followingCount,
    'anchorCount': anchorCount,
    'isVerified': isVerified,
    'joinedAt': joinedAt?.toIso8601String(),
    'createdAt': createdAt.toIso8601String(),
    'updatedAt': updatedAt.toIso8601String(),
  };

  UserModel copyWith({
    String? id,
    String? googleId,
    String? email,
    String? username,
    String? displayName,
    String? bio,
    String? profilePictureUrl,
    String? coverImageUrl,
    int? followerCount,
    int? followingCount,
    int? anchorCount,
    bool? isVerified,
    DateTime? joinedAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return UserModel(
      id: id ?? this.id,
      googleId: googleId ?? this.googleId,
      email: email ?? this.email,
      username: username ?? this.username,
      displayName: displayName ?? this.displayName,
      bio: bio ?? this.bio,
      profilePictureUrl: profilePictureUrl ?? this.profilePictureUrl,
      coverImageUrl: coverImageUrl ?? this.coverImageUrl,
      followerCount: followerCount ?? this.followerCount,
      followingCount: followingCount ?? this.followingCount,
      anchorCount: anchorCount ?? this.anchorCount,
      isVerified: isVerified ?? this.isVerified,
      joinedAt: joinedAt ?? this.joinedAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
```

---

## Repository

```dart
// lib/features/auth/repositories/auth_repository.dart

import 'package:google_sign_in/google_sign_in.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:pod/core/config/app_config.dart';
import 'package:pod/core/network/api_service_provider.dart';
import 'package:pod/features/auth/models/auth_result.dart';
import 'package:pod/features/auth/models/user_model.dart';

part 'auth_repository.g.dart';

@riverpod
AuthRepository authRepository(AuthRepositoryRef ref) {
  return AuthRepository(ref.read(apiServiceProvider.notifier));
}

class AuthRepository {
  final ApiService _api;
  
  AuthRepository(this._api);

  /// Sign in with Google
  Future<AuthResult> loginWithGoogle() async {
    final googleSignIn = GoogleSignIn(
      serverClientId: AppConfig.googleServerClientId,
    );
    
    // Trigger Google Sign-In flow
    final account = await googleSignIn.signIn();
    if (account == null) {
      throw Exception('Google Sign-In was cancelled');
    }
    
    // Get ID token
    final auth = await account.authentication;
    final idToken = auth.idToken;
    if (idToken == null) {
      throw Exception('Failed to get Google ID token');
    }
    
    // Send to backend
    return _api.post(
      AppConfig.authGoogle,
      data: {'googleIdToken': idToken},
      fromJsonT: (json) => AuthResult.fromJson(json as Map<String, dynamic>),
    );
  }

  /// Dev login (development only)
  Future<AuthResult> devLogin({required String email, String? displayName}) async {
    return _api.post(
      AppConfig.authDevLogin,
      data: {
        'email': email,
        'displayName': displayName ?? 'Dev User',
      },
      fromJsonT: (json) => AuthResult.fromJson(json as Map<String, dynamic>),
    );
  }

  /// Check username availability
  Future<bool> checkUsernameAvailability(String username) async {
    try {
      final result = await _api.get(
        '${AppConfig.authCheckUsername}?username=$username',
        fromJsonT: (json) => json as Map<String, dynamic>,
      );
      return result['available'] == true;
    } catch (e) {
      return false;
    }
  }

  /// Set username (one-time)
  Future<UserModel> setUsername(String username) async {
    return _api.patch(
      AppConfig.authSetUsername,
      data: {'username': username},
      fromJsonT: (json) => UserModel.fromJson(json as Map<String, dynamic>),
    );
  }

  /// Get current user
  Future<UserModel> getCurrentUser() async {
    return _api.get(
      AppConfig.usersMe,
      fromJsonT: (json) => UserModel.fromJson(json as Map<String, dynamic>),
    );
  }

  /// Logout
  Future<void> logout(String refreshToken) async {
    await _api.post(
      AppConfig.authLogout,
      data: {'refreshToken': refreshToken},
      fromJsonT: (json) => json,
    );
  }

  /// Refresh token
  Future<AuthResult> refreshToken(String refreshToken) async {
    return _api.post(
      AppConfig.authRefresh,
      data: {'refreshToken': refreshToken},
      fromJsonT: (json) => AuthResult.fromJson(json as Map<String, dynamic>),
    );
  }
}
```

---

## Controller

```dart
// lib/features/auth/controllers/auth_controller.dart

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:pod/core/utils/helpers/shared_prefs.dart';
import 'package:pod/features/auth/models/auth_result.dart';
import 'package:pod/features/auth/models/user_model.dart';
import 'package:pod/features/auth/repositories/auth_repository.dart';

part 'auth_controller.g.dart';

@riverpod
class AuthController extends _$AuthController {
  @override
  FutureOr<UserModel?> build() => null;

  /// Login with Google
  Future<void> loginWithGoogle() async {
    state = const AsyncValue.loading();
    
    state = await AsyncValue.guard(() async {
      final result = await ref.read(authRepositoryProvider).loginWithGoogle();
      await _saveTokens(result);
      return result.user;
    });
  }

  /// Dev login
  Future<void> devLogin({required String email, String? displayName}) async {
    state = const AsyncValue.loading();
    
    state = await AsyncValue.guard(() async {
      final result = await ref.read(authRepositoryProvider).devLogin(
        email: email,
        displayName: displayName,
      );
      await _saveTokens(result);
      return result.user;
    });
  }

  /// Set username
  Future<void> setUsername(String username) async {
    state = const AsyncValue.loading();
    
    state = await AsyncValue.guard(() async {
      final user = await ref.read(authRepositoryProvider).setUsername(username);
      return user;
    });
  }

  /// Logout
  Future<void> logout() async {
    final prefs = await ref.read(sharedPrefsProvider.future);
    final refreshToken = await prefs.getRefreshToken();
    
    if (refreshToken != null) {
      try {
        await ref.read(authRepositoryProvider).logout(refreshToken);
      } catch (_) {
        // Ignore logout errors
      }
    }
    
    await prefs.clearAuth();
    await prefs.setLoggedIn(false);
    state = const AsyncValue.data(null);
  }

  /// Check if user needs username
  Future<bool> checkRequiresUsername() async {
    try {
      final user = await ref.read(authRepositoryProvider).getCurrentUser();
      return !user.hasUsername;
    } catch (e) {
      return false;
    }
  }

  /// Save tokens and login state
  Future<void> _saveTokens(AuthResult result) async {
    final prefs = await ref.read(sharedPrefsProvider.future);
    await prefs.saveToken(result.accessToken);
    await prefs.saveRefreshToken(result.refreshToken);
    await prefs.setLoggedIn(true);
  }
}

/// Provider to track if auth result requires username
@riverpod
class AuthResultState extends _$AuthResultState {
  @override
  AuthResult? build() => null;

  void setResult(AuthResult result) {
    state = result;
  }

  void clear() {
    state = null;
  }
}
```

---

## Routes Update

Update `routes.dart` if not already present:

```dart
// Ensure these routes exist
static const setUsername = '/set-username';
```

Update `app_router.dart`:

```dart
GoRoute(
  path: Routes.setUsername,
  name: 'set-username',
  builder: (context, state) => const UsernameSetupScreen(),
),
```

---

## Dependencies

```yaml
dependencies:
  google_sign_in: ^6.2.1  # Should already be installed
```

---

## Acceptance Criteria

### Login Screen
- [ ] Premium dark design with gradient logo
- [ ] Google Sign-In button with custom styling
- [ ] Loading state during sign-in
- [ ] Error handling with appropriate messages
- [ ] Haptic feedback on interactions
- [ ] Dev login visible only in debug mode
- [ ] Legal text with tappable links
- [ ] Navigates to username setup if required
- [ ] Navigates to home if username exists

### Username Setup Screen
- [ ] Clean input with @ prefix
- [ ] Real-time validation (client-side)
- [ ] Debounced availability check (API)
- [ ] Visual feedback (checkmark/X icon)
- [ ] Requirements checklist
- [ ] Warning about permanent username
- [ ] Submit only when valid + available
- [ ] Haptic feedback throughout
- [ ] Navigates to home on success

### Auth State
- [ ] Tokens saved to SharedPreferences
- [ ] Login state persisted
- [ ] Proper navigation based on state
- [ ] Logout clears all auth data

---

## Testing Checklist

1. Google Sign-In flow (success)
2. Google Sign-In cancelled
3. Google Sign-In error (no internet)
4. New user → username setup flow
5. Existing user → direct to home
6. Username validation (too short, invalid chars)
7. Username availability check
8. Username taken error
9. Username submit success
10. Dev login (debug mode)
11. Logout clears state
12. App restart maintains login state
13. Haptics work on physical device
14. Both dark and light theme

---

## Notes for Code Generator

1. **REPLACE** existing auth screens completely
2. **USE** all shared components (`AppButton`, `AppTextField`, etc.)
3. **USE** `AppColors`, `AppTextStyles`, `AppSizes` from theme
4. **USE** `AppHaptics.feedback()` for all interactions
5. **IMPLEMENT** debounced username availability check
6. **HANDLE** all error states gracefully
7. **SAVE** tokens using `SharedPrefsHelper`
8. **NAVIGATE** using `context.go()` from navigation extensions
9. **RUN** `dart run build_runner build` after creating providers

---

## Existing Files to Update/Remove

### Remove:
- Any existing basic login screen (replace with new)
- Any existing basic auth controller (replace with new)

### Update:
- `app_router.dart` - Add username setup route
- `routes.dart` - Ensure setUsername route exists

---

*This auth flow provides a premium first impression while handling all edge cases for new and returning users.*
