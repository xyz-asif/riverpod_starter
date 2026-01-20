import 'package:google_sign_in/google_sign_in.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pod/core/config/app_config.dart';
import 'package:pod/core/network/api_service_provider.dart';
import 'package:pod/features/auth/models/user_model.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'auth_repository.g.dart';

class AuthRepository {
  final ApiService _api;
  final GoogleSignIn _googleSignIn;

  AuthRepository(this._api, this._googleSignIn);

  Future<AuthResponse> loginWithGoogle() async {
    // 1. Google Sign-In using version 7.2.0 API
    final googleUser = await _googleSignIn.authenticate();

    final googleAuth = googleUser.authentication;
    final idToken = googleAuth.idToken;

    if (idToken == null) {
      throw Exception('Failed to retrieve Google ID Token');
    }

    // 2. Backend Authentication
    return _api.post(
      AppConfig.authGoogle,
      data: {'googleIdToken': idToken},
      fromJsonT: (json) => AuthResponse.fromJson(json as Map<String, dynamic>),
    );
  }

  Future<AuthResponse> devLogin(String email) async {
    if (!AppConfig.isDebug) {
      throw Exception('Dev login only available in debug mode');
    }

    return _api.post(
      AppConfig.authDevLogin,
      data: {'email': email},
      fromJsonT: (json) => AuthResponse.fromJson(json as Map<String, dynamic>),
    );
  }

  Future<AuthResponse> refreshToken(String refreshToken) async {
    return _api.post(
      AppConfig.authRefresh,
      data: {'refreshToken': refreshToken},
      fromJsonT: (json) => AuthResponse.fromJson(json as Map<String, dynamic>),
    );
  }

  Future<void> logout(String refreshToken) async {
    await _api.post(
      AppConfig.authLogout,
      data: {'refreshToken': refreshToken},
      fromJsonT: (json) => json, // We don't care about response data
    );
    await _googleSignIn.signOut();
  }

  Future<UserModel> getMe() async {
    return _api.get(
      AppConfig.authMe,
      fromJsonT: (json) => UserModel.fromJson(json as Map<String, dynamic>),
    );
  }

  Future<void> signOut() async {
    try {
      await _googleSignIn.signOut();
    } catch (_) {}
  }

  /// Check if username is available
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

  /// Set username (one-time operation)
  Future<UserModel> setUsername(String username) async {
    return _api.patch(
      AppConfig.authSetUsername,
      data: {'username': username},
      fromJsonT: (json) => UserModel.fromJson(json as Map<String, dynamic>),
    );
  }
}

@riverpod
Future<AuthRepository> authRepository(Ref ref) async {
  final googleSignIn = GoogleSignIn.instance;
  await googleSignIn.initialize(
    serverClientId: AppConfig.googleServerClientId,
  );

  return AuthRepository(
    ref.read(apiServiceProvider.notifier),
    googleSignIn,
  );
}
