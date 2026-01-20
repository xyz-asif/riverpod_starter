// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$authControllerHash() => r'7157d8272e429871a049f6a69e3f861eb130d877';

/// See also [AuthController].
@ProviderFor(AuthController)
final authControllerProvider =
    AutoDisposeAsyncNotifierProvider<AuthController, UserModel?>.internal(
  AuthController.new,
  name: r'authControllerProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$authControllerHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$AuthController = AutoDisposeAsyncNotifier<UserModel?>;
String _$authResultStateHash() => r'4718b85511efb3550483ea86fa70ddc763dabdc2';

/// Provider to track auth result metadata (requiresUsername, isNewUser)
///
/// Copied from [AuthResultState].
@ProviderFor(AuthResultState)
final authResultStateProvider =
    AutoDisposeNotifierProvider<AuthResultState, AuthResponse?>.internal(
  AuthResultState.new,
  name: r'authResultStateProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$authResultStateHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$AuthResultState = AutoDisposeNotifier<AuthResponse?>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
