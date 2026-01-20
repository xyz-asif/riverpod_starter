import 'package:pod/core/utils/helpers/shared_prefs.dart';
import 'package:pod/features/auth/models/user_model.dart';
import 'package:pod/features/auth/repositories/auth_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'auth_controller.g.dart';

@riverpod
class AuthController extends _$AuthController {
  @override
  FutureOr<UserModel?> build() async {
    final prefs = await ref.watch(sharedPrefsProvider.future);
    final token = await prefs.getToken();

    if (token == null) return null;

    try {
      final repo = await ref.read(authRepositoryProvider.future);
      return await repo.getMe();
    } catch (e) {
      // If token is invalid or expired, clear it
      await prefs.clearAuth();
      return null;
    }
  }

  Future<void> loginWithGoogle() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final repo = await ref.read(authRepositoryProvider.future);
      final response = await repo.loginWithGoogle();

      final prefs = await ref.read(sharedPrefsProvider.future);
      await prefs.saveToken(response.accessToken);
      if (response.refreshToken != null) {
        await prefs.saveRefreshToken(response.refreshToken!);
      }
      await prefs.setLoggedIn(true);

      // Store auth result metadata for navigation
      ref.read(authResultStateProvider.notifier).setResult(response);

      return response.user;
    });
  }

  Future<void> devLogin(String email) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final repo = await ref.read(authRepositoryProvider.future);
      final response = await repo.devLogin(email);

      final prefs = await ref.read(sharedPrefsProvider.future);
      await prefs.saveToken(response.accessToken);
      if (response.refreshToken != null) {
        await prefs.saveRefreshToken(response.refreshToken!);
      }
      await prefs.setLoggedIn(true);

      // Store auth result metadata for navigation
      ref.read(authResultStateProvider.notifier).setResult(response);

      return response.user;
    });
  }

  Future<void> setUsername(String username) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final repo = await ref.read(authRepositoryProvider.future);
      final user = await repo.setUsername(username);

      // Clear auth result after username is set
      ref.read(authResultStateProvider.notifier).clear();

      return user;
    });
  }

  Future<void> signOut() async {
    state = const AsyncValue.loading();
    final prefs = await ref.read(sharedPrefsProvider.future);
    final refreshToken = await prefs.getRefreshToken();

    // Try to logout from server if we have a refresh token
    if (refreshToken != null) {
      try {
        final repo = await ref.read(authRepositoryProvider.future);
        await repo.logout(refreshToken);
      } catch (_) {
        // Ignore errors during logout (e.g. if offline or token already invalid)
      }
    } else {
      // Fallback if no refresh token, just sign out of Google
      final repo = await ref.read(authRepositoryProvider.future);
      await repo.signOut();
    }

    await prefs.clearAuth();
    ref.read(authResultStateProvider.notifier).clear();
    state = const AsyncData(null);
  }
}

/// Provider to track auth result metadata (requiresUsername, isNewUser)
@riverpod
class AuthResultState extends _$AuthResultState {
  @override
  AuthResponse? build() => null;

  void setResult(AuthResponse result) {
    state = result;
  }

  void clear() {
    state = null;
  }
}
