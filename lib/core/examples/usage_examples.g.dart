// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'usage_examples.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$exampleRepositoryHash() => r'576dd1383a594f7cf1c50f17b2206df41fda309f';

/// See also [exampleRepository].
@ProviderFor(exampleRepository)
final exampleRepositoryProvider =
    AutoDisposeProvider<ExampleRepository>.internal(
  exampleRepository,
  name: r'exampleRepositoryProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$exampleRepositoryHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef ExampleRepositoryRef = AutoDisposeProviderRef<ExampleRepository>;
String _$exampleControllerHash() => r'6969b7c5e6718687185457d4e0e40ee51fa09b16';

/// --------------------------------------------------------------------------
/// 3. CONTROLLERS
/// --------------------------------------------------------------------------
/// Controllers manage state and business logic.
/// They use `AsyncNotifier` from Riverpod 2.0.
/// They access Repositories and SharedPrefs.
///
///
/// Copied from [ExampleController].
@ProviderFor(ExampleController)
final exampleControllerProvider = AutoDisposeAsyncNotifierProvider<
    ExampleController, List<ExampleModel>>.internal(
  ExampleController.new,
  name: r'exampleControllerProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$exampleControllerHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$ExampleController = AutoDisposeAsyncNotifier<List<ExampleModel>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
