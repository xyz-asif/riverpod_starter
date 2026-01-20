// lib/core/examples/usage_examples.dart

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:pod/core/config/app_config.dart';
import 'package:pod/core/network/api_service_provider.dart';
import 'package:pod/core/utils/snackbar.dart';
import 'package:pod/core/constants/app_sizes.dart';
import 'package:pod/core/theme/app_text_styles.dart';

part 'usage_examples.g.dart';

/// --------------------------------------------------------------------------
/// 1. MODELS
/// --------------------------------------------------------------------------
/// Models should be immutable and include `fromJson`, `toJson`, and `copyWith`.
/// They are pure data holders.
///
class ExampleModel {
  final String id;
  final String name;
  final String? email;

  const ExampleModel({
    required this.id,
    required this.name,
    this.email,
  });

  // ✅ REQUIRED: Factory constructor for JSON deserialization
  factory ExampleModel.fromJson(Map<String, dynamic> json) {
    return ExampleModel(
      id: json['id'] as String,
      name: json['name'] as String,
      email: json['email'] as String?,
    );
  }

  // ✅ REQUIRED: Method for JSON serialization
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
    };
  }

  // ✅ REQUIRED: CopyWith for immutability updates
  ExampleModel copyWith({
    String? id,
    String? name,
    String? email,
  }) {
    return ExampleModel(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
    );
  }
}

/// --------------------------------------------------------------------------
/// 2. REPOSITORIES
/// --------------------------------------------------------------------------
/// Repositories are responsible for data fetching and API calls.
/// They ONLY access the `ApiService`.
/// They DO NOT manage state.
///
class ExampleRepository {
  final dynamic _api; // Types reference to ApiService

  ExampleRepository(this._api);

  // GET Example
  Future<List<ExampleModel>> getItems() async {
    return _api.get(
      '/examples',
      // Provide a transformer to convert response to List<ExampleModel>
      fromJsonT: (json) => (json as List)
          .map((e) => ExampleModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  // GET Single Item Example
  Future<ExampleModel> getItem(String id) async {
    return _api.get(
      '/examples/$id',
      fromJsonT: (json) => ExampleModel.fromJson(json as Map<String, dynamic>),
    );
  }

  // POST Example (Create)
  Future<ExampleModel> createItem(Map<String, dynamic> data) async {
    return _api.post(
      '/examples',
      data: data,
      fromJsonT: (json) => ExampleModel.fromJson(json as Map<String, dynamic>),
    );
  }

  // PUT Example (Full Update)
  Future<ExampleModel> updateItem(String id, Map<String, dynamic> data) async {
    return _api.put(
      '/examples/$id',
      data: data,
      fromJsonT: (json) => ExampleModel.fromJson(json as Map<String, dynamic>),
    );
  }

  // PATCH Example (Partial Update)
  Future<ExampleModel> patchItem(String id, Map<String, dynamic> data) async {
    return _api.patch(
      '/examples/$id',
      data: data,
      fromJsonT: (json) => ExampleModel.fromJson(json as Map<String, dynamic>),
    );
  }

  // DELETE Example
  Future<void> deleteItem(String id) async {
    await _api.delete('/examples/$id');
  }
}

// ✅ Riverpod Provider for the Repository
@riverpod
ExampleRepository exampleRepository(ExampleRepositoryRef ref) {
  return ExampleRepository(ref.read(apiServiceProvider.notifier));
}

/// --------------------------------------------------------------------------
/// 3. CONTROLLERS
/// --------------------------------------------------------------------------
/// Controllers manage state and business logic.
/// They use `AsyncNotifier` from Riverpod 2.0.
/// They access Repositories and SharedPrefs.
///
@riverpod
class ExampleController extends _$ExampleController {
  // ✅ Build method initializes the state, often by fetching data
  @override
  FutureOr<List<ExampleModel>> build() async {
    return _fetchItems();
  }

  Future<List<ExampleModel>> _fetchItems() async {
    final repository = ref.read(exampleRepositoryProvider);
    return repository.getItems();
  }

  // Method to refresh data
  Future<void> refresh() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() => _fetchItems());
  }

  // Method executing a POST request
  Future<void> addItem(String name, String email) async {
    // 1. Set loading state (optional, if you want full screen loader or similar)
    // state = const AsyncValue.loading();

    // 2. Perform the action
    final repository = ref.read(exampleRepositoryProvider);
    final result = await AsyncValue.guard(() async {
      await repository.createItem({'name': name, 'email': email});
      // 3. Refresh list after mutation to get updated data
      return _fetchItems();
    });

    // 4. Update state with the result (data or error)
    // Note: If you don't want to reload the whole list, you can manually update the list in state
    if (result.hasError) {
      // Handle specific errors if needed, or let the UI handle it via ref.listen
      state = AsyncValue.error(result.error!, result.stackTrace!);
    } else {
      state = result;
    }
  }

  // Method executing a DELETE request
  Future<void> deleteItem(String id) async {
    final repository = ref.read(exampleRepositoryProvider);

    // Optimistic update example (removing from list before API confirms)
    // OR strict update (waiting for API). Here is strict:

    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      await repository.deleteItem(id);
      return _fetchItems();
    });
  }
}

/// --------------------------------------------------------------------------
/// 4. UI / SCREENS
/// --------------------------------------------------------------------------
/// Screens are ConsumerWidgets.
/// They listen to providers for side effects (navigation, snackbars).
/// They watch providers for building UI.
/// They use ScreenUtil for all dimensions.
///
class UsageExampleScreen extends ConsumerWidget {
  const UsageExampleScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // ✅ 1. Side effects (Navigation, Snackbars) using ref.listen
    ref.listen(exampleControllerProvider, (previous, next) {
      next.whenOrNull(error: (error, stackTrace) {
        AppSnackBar.error(context, error.toString());
      }, data: (data) {
        // If needed, show success message only on specific transitions
        if (previous?.isLoading == true && !next.isLoading) {
          // AppSnackBar.success(context, 'Operation successful');
        }
      });
    });

    // ✅ 2. Watch state for UI building
    final exampleState = ref.watch(exampleControllerProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Usage Examples'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () =>
                ref.read(exampleControllerProvider.notifier).refresh(),
          ),
        ],
      ),
      body: exampleState.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(child: Text('Error: $err')),
        data: (items) {
          if (items.isEmpty) {
            return const Center(child: Text('No items found'));
          }
          return ListView.separated(
            // ✅ ScreenUtil: Padding
            padding: EdgeInsets.all(AppSizes.md),
            itemCount: items.length,
            separatorBuilder: (context, index) =>
                SizedBox(height: 16.h), // ✅ ScreenUtil: Height
            itemBuilder: (context, index) {
              final item = items[index];
              return _ExampleItemTile(item: item);
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Example of triggering a POST action
          ref
              .read(exampleControllerProvider.notifier)
              .addItem('New User', 'test@test.com');
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}

/// --------------------------------------------------------------------------
/// 5. WIDGETS
/// --------------------------------------------------------------------------
/// Reusable widgets extracted from screens.
/// adhere to the same styling and sizing rules.
///
class _ExampleItemTile extends ConsumerWidget {
  final ExampleModel item;

  const _ExampleItemTile({required this.item});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      // ✅ ScreenUtil: Dimensions and Radius
      padding: EdgeInsets.all(12.r),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppSizes.radiusMedium),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10.r,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 48.r,
            height: 48.r,
            decoration: BoxDecoration(
              color: Colors.blue.shade100,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                item.name.substring(0, 1).toUpperCase(),
                style: AppTextStyles.h3,
              ),
            ),
          ),
          SizedBox(width: 16.w), // ✅ ScreenUtil: Spacing
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.name,
                  style: AppTextStyles.bodyLarge,
                ),
                SizedBox(height: 4.h),
                Text(
                  item.email ?? 'No email',
                  style: AppTextStyles.caption,
                ),
              ],
            ),
          ),
          // Example of DELETE action trigger
          IconButton(
            icon: Icon(Icons.delete, size: 24.r, color: Colors.red),
            onPressed: () {
              ref.read(exampleControllerProvider.notifier).deleteItem(item.id);
            },
          ),
          // Example of PATCH/PUT action trigger could go here
          IconButton(
            icon: Icon(Icons.edit, size: 24.r, color: Colors.blue),
            onPressed: () async {
              // Accessing the API directly ONLY for extremely simple examples or if repository is exposed,
              // but normally you go through the controller.
              // Here we assume the Controller has an update method.
              // ref.read(exampleControllerProvider.notifier).updateItem(item.id, {'name': 'Updated Name'});
            },
          ),
        ],
      ),
    );
  }
}
