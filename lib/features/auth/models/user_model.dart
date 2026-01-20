import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_model.freezed.dart';
part 'user_model.g.dart';

@freezed
class UserModel with _$UserModel {
  const UserModel._();

  const factory UserModel({
    required String id,
    required String email,
    String? username, // Made optional for new users
    String? googleId,
    String? displayName,
    String? bio,
    String? profilePictureUrl,
    String? coverImageUrl,
    @Default(0) int followerCount,
    @Default(0) int followingCount,
    @Default(0) int anchorCount,
    @Default(false) bool isVerified,
    DateTime? joinedAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _UserModel;

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);

  // Helper to check if user has set a username
  bool get hasUsername => username != null && username!.isNotEmpty;
}

@freezed
class AuthResponse with _$AuthResponse {
  const factory AuthResponse({
    required UserModel user,
    required String accessToken,
    String? refreshToken,
    @Default(false) bool isNewUser,
    @Default(false) bool requiresUsername,
  }) = _AuthResponse;

  factory AuthResponse.fromJson(Map<String, dynamic> json) =>
      _$AuthResponseFromJson(json);
}
