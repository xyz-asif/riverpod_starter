# MAIN_SHELL.md

## Feature: Main App Shell with Bottom Navigation

---

## Overview

The main application shell with bottom navigation, 4 tabs, and a center FAB for creating anchors. Focus on functionality first with minimal animations. Home tab is fully implemented, other tabs have placeholders.

---

## User Stories

- As a user, I can navigate between main sections using bottom tabs
- As a user, I can see my pinned anchors prominently at the top
- As a user, I can see all my anchors in a scrollable list
- As a user, I can pull to refresh my anchors
- As a user, I can tap the FAB to create a new anchor
- As a user, I see helpful empty states when I have no anchors

---

## API Endpoints Used

| Endpoint | Method | Purpose |
|----------|--------|---------|
| `/anchors` | GET | List user's anchors (with userId query param) |
| `/users/{id}/pinned` | GET | Get user's pinned anchors |

---

## File Structure

```
lib/features/
├── shell/
│   ├── main_shell.dart
│   └── widgets/
│       └── bottom_nav_bar.dart
├── home/
│   ├── screens/
│   │   └── home_screen.dart
│   ├── controllers/
│   │   └── home_controller.dart
│   ├── repositories/
│   │   └── anchor_repository.dart
│   ├── models/
│   │   ├── anchor_model.dart
│   │   └── home_data.dart
│   └── widgets/
│       ├── home_app_bar.dart
│       ├── pinned_anchors_section.dart
│       ├── anchor_list.dart
│       └── anchor_card.dart
├── feed/
│   └── screens/
│       └── feed_screen.dart
├── search/
│   └── screens/
│       └── search_screen.dart
└── profile/
    └── screens/
        └── profile_screen.dart
```

---

## Models

### AnchorModel

**File:** `lib/features/home/models/anchor_model.dart`

```dart
enum AnchorVisibility {
  private,
  unlisted,
  public;

  static AnchorVisibility fromString(String? value) {
    return AnchorVisibility.values.firstWhere(
      (e) => e.name == value?.toLowerCase(),
      orElse: () => AnchorVisibility.private,
    );
  }
}

class AnchorModel {
  final String id;
  final String userId;
  final String title;
  final String? description;
  final String? coverMediaType;
  final String? coverMediaValue;
  final AnchorVisibility visibility;
  final bool isPinned;
  final List<String> tags;
  final int likeCount;
  final int cloneCount;
  final int commentCount;
  final int viewCount;
  final int itemCount;
  final DateTime createdAt;
  final DateTime updatedAt;

  const AnchorModel({
    required this.id,
    required this.userId,
    required this.title,
    this.description,
    this.coverMediaType,
    this.coverMediaValue,
    required this.visibility,
    this.isPinned = false,
    this.tags = const [],
    this.likeCount = 0,
    this.cloneCount = 0,
    this.commentCount = 0,
    this.viewCount = 0,
    this.itemCount = 0,
    required this.createdAt,
    required this.updatedAt,
  });

  factory AnchorModel.fromJson(Map<String, dynamic> json) {
    return AnchorModel(
      id: json['id'] ?? json['_id'],
      userId: json['userId'],
      title: json['title'],
      description: json['description'],
      coverMediaType: json['coverMediaType'],
      coverMediaValue: json['coverMediaValue'],
      visibility: AnchorVisibility.fromString(json['visibility']),
      isPinned: json['isPinned'] ?? false,
      tags: List<String>.from(json['tags'] ?? []),
      likeCount: json['likeCount'] ?? 0,
      cloneCount: json['cloneCount'] ?? 0,
      commentCount: json['commentCount'] ?? 0,
      viewCount: json['viewCount'] ?? 0,
      itemCount: json['itemCount'] ?? 0,
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'userId': userId,
    'title': title,
    'description': description,
    'coverMediaType': coverMediaType,
    'coverMediaValue': coverMediaValue,
    'visibility': visibility.name,
    'isPinned': isPinned,
    'tags': tags,
  };

  AnchorModel copyWith({
    String? title,
    String? description,
    AnchorVisibility? visibility,
    bool? isPinned,
    int? itemCount,
  }) {
    return AnchorModel(
      id: id,
      userId: userId,
      title: title ?? this.title,
      description: description ?? this.description,
      coverMediaType: coverMediaType,
      coverMediaValue: coverMediaValue,
      visibility: visibility ?? this.visibility,
      isPinned: isPinned ?? this.isPinned,
      tags: tags,
      likeCount: likeCount,
      cloneCount: cloneCount,
      commentCount: commentCount,
      viewCount: viewCount,
      itemCount: itemCount ?? this.itemCount,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
```

### HomeData

**File:** `lib/features/home/models/home_data.dart`

```dart
class HomeData {
  final List<AnchorModel> anchors;
  final List<AnchorModel> pinnedAnchors;

  const HomeData({
    required this.anchors,
    required this.pinnedAnchors,
  });
}
```

---

## Repository

**File:** `lib/features/home/repositories/anchor_repository.dart`

```dart
@riverpod
AnchorRepository anchorRepository(AnchorRepositoryRef ref) {
  return AnchorRepository(ref.read(apiServiceProvider.notifier));
}

class AnchorRepository {
  final ApiService _api;

  AnchorRepository(this._api);

  Future<List<AnchorModel>> getAnchors({
    required String userId,
    int page = 1,
    int limit = 50,
  }) async {
    return _api.get(
      AppConfig.anchors,
      queryParameters: {'userId': userId, 'page': page, 'limit': limit},
      fromJsonT: (json) {
        final data = json as Map<String, dynamic>;
        final anchors = data['data'] as List;
        return anchors.map((e) => AnchorModel.fromJson(e)).toList();
      },
    );
  }

  Future<List<AnchorModel>> getPinnedAnchors(String userId) async {
    return _api.get(
      AppConfig.userPinned(userId),
      fromJsonT: (json) {
        final list = json as List;
        return list.map((e) => AnchorModel.fromJson(e)).toList();
      },
    );
  }

  Future<AnchorModel> createAnchor({
    required String title,
    String? description,
    String? coverMediaType,
    String? coverMediaValue,
    String visibility = 'public',
    List<String>? tags,
  }) async {
    return _api.post(
      AppConfig.anchors,
      data: {
        'title': title,
        if (description != null) 'description': description,
        if (coverMediaType != null) 'coverMediaType': coverMediaType,
        if (coverMediaValue != null) 'coverMediaValue': coverMediaValue,
        'visibility': visibility,
        if (tags != null) 'tags': tags,
      },
      fromJsonT: (json) => AnchorModel.fromJson(json),
    );
  }

  Future<void> deleteAnchor(String anchorId) async {
    await _api.delete(AppConfig.anchor(anchorId), fromJsonT: (json) => json);
  }

  Future<bool> togglePin(String anchorId) async {
    return _api.patch(
      AppConfig.anchorPin(anchorId),
      fromJsonT: (json) => (json as Map<String, dynamic>)['isPinned'] as bool,
    );
  }
}
```

---

## Controller

**File:** `lib/features/home/controllers/home_controller.dart`

```dart
@riverpod
class HomeController extends _$HomeController {
  @override
  FutureOr<HomeData> build() async {
    return const HomeData(anchors: [], pinnedAnchors: []);
  }

  Future<void> loadAnchors() async {
    state = const AsyncValue.loading();
    
    state = await AsyncValue.guard(() async {
      final user = ref.read(authControllerProvider).valueOrNull;
      if (user == null) throw Exception('User not logged in');

      final repo = ref.read(anchorRepositoryProvider);
      
      final results = await Future.wait([
        repo.getAnchors(userId: user.id),
        repo.getPinnedAnchors(user.id),
      ]);

      final allAnchors = results[0];
      final pinnedAnchors = results[1];

      final pinnedIds = pinnedAnchors.map((e) => e.id).toSet();
      final unpinnedAnchors = allAnchors.where((a) => !pinnedIds.contains(a.id)).toList();
      unpinnedAnchors.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));

      return HomeData(anchors: unpinnedAnchors, pinnedAnchors: pinnedAnchors);
    });
  }

  Future<void> refresh() async => loadAnchors();
}
```

---

## Main Shell

**File:** `lib/features/shell/main_shell.dart`

```dart
class MainShell extends ConsumerStatefulWidget {
  const MainShell({super.key});

  @override
  ConsumerState<MainShell> createState() => _MainShellState();
}

class _MainShellState extends ConsumerState<MainShell> {
  int _currentIndex = 0;

  final List<Widget> _screens = const [
    HomeScreen(),
    FeedScreen(),
    SizedBox.shrink(),
    SearchScreen(),
    ProfileScreen(),
  ];

  void _onTabSelected(int index) {
    if (index == 2) {
      AppHaptics.feedback(HapticType.medium);
      AppSnackBar.info(context, 'Create anchor coming soon!');
      return;
    }
    AppHaptics.feedback(HapticType.selection);
    setState(() => _currentIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex == 2 ? 0 : _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: BottomNavBar(
        currentIndex: _currentIndex,
        onTap: _onTabSelected,
      ),
    );
  }
}
```

---

## Bottom Nav Bar

**File:** `lib/features/shell/widgets/bottom_nav_bar.dart`

```dart
class BottomNavBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const BottomNavBar({super.key, required this.currentIndex, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80.h + MediaQuery.of(context).padding.bottom,
      decoration: BoxDecoration(
        color: AppColors.surface1,
        border: Border(top: BorderSide(color: AppColors.border, width: 0.5)),
      ),
      child: SafeArea(
        top: false,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _NavItem(icon: Icons.home_outlined, activeIcon: Icons.home_rounded, label: 'Home', isSelected: currentIndex == 0, onTap: () => onTap(0)),
            _NavItem(icon: Icons.article_outlined, activeIcon: Icons.article_rounded, label: 'Feed', isSelected: currentIndex == 1, onTap: () => onTap(1)),
            _CenterFab(onTap: () => onTap(2)),
            _NavItem(icon: Icons.search_outlined, activeIcon: Icons.search_rounded, label: 'Search', isSelected: currentIndex == 3, onTap: () => onTap(3)),
            _NavItem(icon: Icons.person_outline_rounded, activeIcon: Icons.person_rounded, label: 'Profile', isSelected: currentIndex == 4, onTap: () => onTap(4)),
          ],
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon, activeIcon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _NavItem({required this.icon, required this.activeIcon, required this.label, required this.isSelected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: 64.w,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(isSelected ? activeIcon : icon, size: 24.r, color: isSelected ? AppColors.primary : AppColors.textTertiary),
            SizedBox(height: 4.h),
            Text(label, style: AppTextStyles.captionSmall.copyWith(color: isSelected ? AppColors.primary : AppColors.textTertiary, fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400)),
          ],
        ),
      ),
    );
  }
}

class _CenterFab extends StatelessWidget {
  final VoidCallback onTap;
  const _CenterFab({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 56.r,
        height: 56.r,
        decoration: BoxDecoration(
          gradient: AppGradients.primary,
          shape: BoxShape.circle,
          boxShadow: [BoxShadow(color: AppColors.primary.withOpacity(0.3), blurRadius: 12, offset: Offset(0, 4.h))],
        ),
        child: Icon(Icons.add_rounded, color: AppColors.white, size: 28.r),
      ),
    );
  }
}
```

---

## Home Screen

**File:** `lib/features/home/screens/home_screen.dart`

```dart
class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});
  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => ref.read(homeControllerProvider.notifier).loadAnchors());
  }

  Future<void> _onRefresh() async {
    AppHaptics.feedback(HapticType.light);
    await ref.read(homeControllerProvider.notifier).refresh();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(homeControllerProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            const HomeAppBar(),
            Expanded(
              child: state.when(
                loading: () => const _LoadingState(),
                error: (error, _) => _ErrorState(message: error.toString(), onRetry: () => ref.read(homeControllerProvider.notifier).loadAnchors()),
                data: (homeData) {
                  if (homeData.anchors.isEmpty && homeData.pinnedAnchors.isEmpty) return const _EmptyState();
                  return _ContentState(homeData: homeData, onRefresh: _onRefresh);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
```

---

## Home App Bar

**File:** `lib/features/home/widgets/home_app_bar.dart`

```dart
class HomeAppBar extends StatelessWidget {
  const HomeAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 56.h,
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Row(
        children: [
          Container(
            width: 32.r, height: 32.r,
            decoration: BoxDecoration(gradient: AppGradients.primary, borderRadius: BorderRadius.circular(8.r)),
            child: Icon(Icons.anchor_rounded, color: AppColors.white, size: 20.r),
          ),
          SizedBox(width: 10.w),
          Text('Anchor', style: AppTextStyles.titleLarge.copyWith(color: AppColors.textPrimary, fontWeight: FontWeight.w700)),
          const Spacer(),
          GestureDetector(
            onTap: () {
              AppHaptics.feedback(HapticType.light);
              AppSnackBar.info(context, 'Notifications coming soon!');
            },
            child: Container(
              width: 40.r, height: 40.r,
              decoration: BoxDecoration(color: AppColors.surface2, borderRadius: BorderRadius.circular(12.r)),
              child: Icon(Icons.notifications_outlined, color: AppColors.textPrimary, size: 22.r),
            ),
          ),
        ],
      ),
    );
  }
}
```

---

## Pinned Anchors Section

**File:** `lib/features/home/widgets/pinned_anchors_section.dart`

```dart
class PinnedAnchorsSection extends StatelessWidget {
  final List<AnchorModel> pinnedAnchors;
  const PinnedAnchorsSection({super.key, required this.pinnedAnchors});

  @override
  Widget build(BuildContext context) {
    if (pinnedAnchors.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Text('Pinned', style: AppTextStyles.titleMedium.copyWith(color: AppColors.textPrimary)),
        ),
        SizedBox(height: 12.h),
        SizedBox(
          height: 120.h,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            itemCount: pinnedAnchors.length,
            separatorBuilder: (_, __) => SizedBox(width: 12.w),
            itemBuilder: (context, index) => _PinnedCard(anchor: pinnedAnchors[index]),
          ),
        ),
        SizedBox(height: 24.h),
      ],
    );
  }
}

class _PinnedCard extends StatelessWidget {
  final AnchorModel anchor;
  const _PinnedCard({required this.anchor});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        AppHaptics.feedback(HapticType.light);
        AppSnackBar.info(context, 'Anchor detail coming soon!');
      },
      child: Container(
        width: 140.w,
        padding: EdgeInsets.all(16.r),
        decoration: BoxDecoration(color: AppColors.surface1, borderRadius: BorderRadius.circular(16.r), border: Border.all(color: AppColors.border, width: 0.5)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 40.r, height: 40.r,
              decoration: BoxDecoration(color: AppColors.surface2, borderRadius: BorderRadius.circular(10.r)),
              child: Center(child: anchor.coverMediaType == 'emoji' ? Text(anchor.coverMediaValue ?? '📁', style: TextStyle(fontSize: 24.sp)) : Icon(Icons.folder_rounded, color: AppColors.textTertiary, size: 24.r)),
            ),
            const Spacer(),
            Text(anchor.title, style: AppTextStyles.titleSmall.copyWith(color: AppColors.textPrimary), maxLines: 1, overflow: TextOverflow.ellipsis),
            SizedBox(height: 4.h),
            Text('${anchor.itemCount} items', style: AppTextStyles.caption.copyWith(color: AppColors.textTertiary)),
          ],
        ),
      ),
    );
  }
}
```

---

## Anchor List & Card

**File:** `lib/features/home/widgets/anchor_list.dart`

```dart
class AnchorList extends StatelessWidget {
  final List<AnchorModel> anchors;
  const AnchorList({super.key, required this.anchors});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(padding: EdgeInsets.symmetric(horizontal: 20.w), child: Text('All Anchors', style: AppTextStyles.titleMedium.copyWith(color: AppColors.textPrimary))),
        SizedBox(height: 12.h),
        ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          itemCount: anchors.length,
          separatorBuilder: (_, __) => SizedBox(height: 12.h),
          itemBuilder: (context, index) => AnchorCard(anchor: anchors[index]),
        ),
        SizedBox(height: 100.h),
      ],
    );
  }
}
```

**File:** `lib/features/home/widgets/anchor_card.dart`

```dart
class AnchorCard extends StatelessWidget {
  final AnchorModel anchor;
  const AnchorCard({super.key, required this.anchor});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        AppHaptics.feedback(HapticType.light);
        AppSnackBar.info(context, 'Anchor detail coming soon!');
      },
      child: Container(
        padding: EdgeInsets.all(16.r),
        decoration: BoxDecoration(color: AppColors.surface1, borderRadius: BorderRadius.circular(12.r), border: Border.all(color: AppColors.border, width: 0.5)),
        child: Row(
          children: [
            Container(
              width: 48.r, height: 48.r,
              decoration: BoxDecoration(color: AppColors.surface2, borderRadius: BorderRadius.circular(12.r)),
              child: Center(child: anchor.coverMediaType == 'emoji' ? Text(anchor.coverMediaValue ?? '📁', style: TextStyle(fontSize: 24.sp)) : Icon(Icons.folder_rounded, color: AppColors.textTertiary, size: 24.r)),
            ),
            SizedBox(width: 14.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(anchor.title, style: AppTextStyles.titleSmall.copyWith(color: AppColors.textPrimary), maxLines: 1, overflow: TextOverflow.ellipsis),
                  SizedBox(height: 4.h),
                  Row(children: [
                    Text('${anchor.itemCount} items', style: AppTextStyles.caption.copyWith(color: AppColors.textTertiary)),
                    SizedBox(width: 8.w),
                    Icon(_getVisibilityIcon(), size: 12.r, color: AppColors.textTertiary),
                    SizedBox(width: 4.w),
                    Text(anchor.visibility.name.capitalize(), style: AppTextStyles.captionSmall.copyWith(color: AppColors.textTertiary)),
                  ]),
                ],
              ),
            ),
            Icon(Icons.chevron_right_rounded, color: AppColors.textTertiary, size: 24.r),
          ],
        ),
      ),
    );
  }

  IconData _getVisibilityIcon() {
    switch (anchor.visibility) {
      case AnchorVisibility.private: return Icons.lock_outline_rounded;
      case AnchorVisibility.unlisted: return Icons.link_rounded;
      case AnchorVisibility.public: return Icons.public_rounded;
    }
  }
}

extension StringExtension on String {
  String capitalize() => isEmpty ? this : '${this[0].toUpperCase()}${substring(1)}';
}
```

---

## Home Screen States

Inside home_screen.dart, add these private classes:

```dart
class _ContentState extends StatelessWidget {
  final HomeData homeData;
  final Future<void> Function() onRefresh;
  const _ContentState({required this.homeData, required this.onRefresh});

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: onRefresh,
      color: AppColors.primary,
      backgroundColor: AppColors.surface2,
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 16.h),
            if (homeData.pinnedAnchors.isNotEmpty) PinnedAnchorsSection(pinnedAnchors: homeData.pinnedAnchors),
            if (homeData.anchors.isNotEmpty) AnchorList(anchors: homeData.anchors),
          ],
        ),
      ),
    );
  }
}

class _LoadingState extends StatelessWidget {
  const _LoadingState();
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(20.r),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppShimmer(width: 60.w, height: 20.h),
          SizedBox(height: 12.h),
          Row(children: [AppShimmer(width: 140.w, height: 120.h, borderRadius: 16.r), SizedBox(width: 12.w), AppShimmer(width: 140.w, height: 120.h, borderRadius: 16.r)]),
          SizedBox(height: 24.h),
          AppShimmer(width: 80.w, height: 20.h),
          SizedBox(height: 12.h),
          ...List.generate(5, (_) => Padding(padding: EdgeInsets.only(bottom: 12.h), child: AppShimmer(width: double.infinity, height: 80.h, borderRadius: 12.r))),
        ],
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(40.r),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(width: 80.r, height: 80.r, decoration: BoxDecoration(color: AppColors.surface2, shape: BoxShape.circle), child: Icon(Icons.anchor_rounded, size: 40.r, color: AppColors.textTertiary)),
            SizedBox(height: 24.h),
            Text('No anchors yet', style: AppTextStyles.titleLarge.copyWith(color: AppColors.textPrimary)),
            SizedBox(height: 8.h),
            Text('Create your first anchor to start\nsaving links, notes, and more.', style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textSecondary), textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}

class _ErrorState extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;
  const _ErrorState({required this.message, required this.onRetry});
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(40.r),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.error_outline_rounded, size: 64.r, color: AppColors.error),
            SizedBox(height: 16.h),
            Text('Something went wrong', style: AppTextStyles.titleMedium.copyWith(color: AppColors.textPrimary)),
            SizedBox(height: 8.h),
            Text(message, style: AppTextStyles.bodySmall.copyWith(color: AppColors.textSecondary), textAlign: TextAlign.center),
            SizedBox(height: 24.h),
            AppButton(text: 'Try Again', onPressed: onRetry, variant: AppButtonVariant.outline, size: AppButtonSize.small),
          ],
        ),
      ),
    );
  }
}
```

---

## Placeholder Screens

**File:** `lib/features/feed/screens/feed_screen.dart`

```dart
class FeedScreen extends StatelessWidget {
  const FeedScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        Icon(Icons.article_outlined, size: 64.r, color: AppColors.textTertiary),
        SizedBox(height: 16.h),
        Text('Feed', style: AppTextStyles.titleLarge.copyWith(color: AppColors.textPrimary)),
        SizedBox(height: 8.h),
        Text('Coming soon', style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textSecondary)),
      ])),
    );
  }
}
```

**File:** `lib/features/search/screens/search_screen.dart`

```dart
class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        Icon(Icons.search_rounded, size: 64.r, color: AppColors.textTertiary),
        SizedBox(height: 16.h),
        Text('Search', style: AppTextStyles.titleLarge.copyWith(color: AppColors.textPrimary)),
        SizedBox(height: 8.h),
        Text('Coming soon', style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textSecondary)),
      ])),
    );
  }
}
```

**File:** `lib/features/profile/screens/profile_screen.dart`

```dart
class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Icon(Icons.person_outline_rounded, size: 64.r, color: AppColors.textTertiary),
          SizedBox(height: 16.h),
          Text('Profile', style: AppTextStyles.titleLarge.copyWith(color: AppColors.textPrimary)),
          SizedBox(height: 8.h),
          Text('Coming soon', style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textSecondary)),
          SizedBox(height: 32.h),
          AppButton(
            text: 'Logout',
            variant: AppButtonVariant.outline,
            size: AppButtonSize.small,
            isFullWidth: false,
            onPressed: () async {
              await ref.read(authControllerProvider.notifier).logout();
              if (context.mounted) context.go(Routes.login);
            },
          ),
        ])),
      ),
    );
  }
}
```

---

## Routes Update

**File:** `lib/core/routing/app_router.dart`

Add this route:

```dart
GoRoute(
  path: Routes.home,
  name: 'home',
  builder: (context, state) => const MainShell(),
),
```

---

## Acceptance Criteria

- [ ] Bottom nav with 4 tabs + center FAB
- [ ] Tab switching works with haptics
- [ ] FAB shows toast
- [ ] Home shows pinned anchors section
- [ ] Home shows all anchors list
- [ ] Pull to refresh works
- [ ] Loading shimmer state
- [ ] Empty state when no anchors
- [ ] Error state with retry
- [ ] Placeholder screens for Feed, Search, Profile
- [ ] Logout works from Profile

---

## Testing Checklist

1. Login → see home screen
2. Empty state if no anchors
3. Pull to refresh
4. Navigate all tabs
5. FAB toast
6. Logout from profile
7. Haptics work

---

## Notes for Code Generator

1. CREATE all files in structure
2. USE AppColors, AppTextStyles, AppSizes
3. USE AppHaptics for interactions
4. RUN `dart run build_runner build` after
5. UPDATE app_router.dart with home route
6. IMPORT auth controller for user ID

---

*Next: CREATE_ANCHOR.md for FAB action*
