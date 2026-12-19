import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:nutri_mind_ai/core/localization/app_strings.dart';
import 'package:nutri_mind_ai/features/challenges/presentation/cubit/challenges_cubit.dart';
import 'package:nutri_mind_ai/features/home_nav/screens/profile/profile_header.dart';
import 'package:nutri_mind_ai/features/nutrition/presentation/cubit/nutrition_cubit.dart';

class HomeNav extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  const HomeNav({
    super.key,
    required this.navigationShell,
  });

  void _onTap(int index) {
    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex,
    );
  }

  void _showSearchSheet(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final nutritionState = context.read<NutritionCubit>().state;
    final challengesState = context.read<ChallengesCubit>().state;

    final meals = nutritionState is NutritionLoaded
        ? nutritionState.dailyLog.meals
        : const [];
    final challenges = challengesState is ChallengesLoaded
        ? challengesState.allChallenges
        : const [];

    showModalBottomSheet<void>(
      context: context,
      useRootNavigator: true,
      isScrollControlled: true,
      backgroundColor: colorScheme.surfaceContainer,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetContext) {
        String query = '';
        return StatefulBuilder(
          builder: (context, setModalState) {
            final q = query.trim().toLowerCase();
            final matchedMeals = meals
                .where((m) => q.isEmpty || m.name.toLowerCase().contains(q))
                .toList();
            final matchedChallenges = challenges
                .where((c) =>
                    q.isEmpty ||
                    c.title.toLowerCase().contains(q) ||
                    c.subtitle.toLowerCase().contains(q))
                .toList();

            return DraggableScrollableSheet(
              expand: false,
              initialChildSize: 0.7,
              maxChildSize: 0.9,
              builder: (_, scrollCtrl) => Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    TextField(
                      autofocus: true,
                      decoration: const InputDecoration(
                        prefixIcon: Icon(Icons.search),
                        hintText: AppStrings.searchHint,
                      ),
                      onChanged: (val) => setModalState(() => query = val),
                    ),
                    const SizedBox(height: 16),
                    Expanded(
                      child: (matchedMeals.isEmpty && matchedChallenges.isEmpty)
                          ? Center(
                              child: Text(
                                AppStrings.noSearchResults,
                                style: textTheme.bodyMedium?.copyWith(
                                  color: colorScheme.onSurfaceVariant,
                                ),
                              ),
                            )
                          : ListView(
                              controller: scrollCtrl,
                              children: [
                                if (matchedMeals.isNotEmpty) ...[
                                  Text(
                                    AppStrings.todaysMeals,
                                    style: textTheme.titleMedium?.copyWith(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  ...matchedMeals.map(
                                    (m) => ListTile(
                                      leading: const Icon(Icons.restaurant),
                                      title: Text(m.name),
                                      subtitle: Text('${m.calories} kcal'),
                                      onTap: () {
                                        Navigator.pop(sheetContext);
                                        navigationShell.goBranch(0);
                                      },
                                    ),
                                  ),
                                  const SizedBox(height: 16),
                                ],
                                if (matchedChallenges.isNotEmpty) ...[
                                  Text(
                                    AppStrings.communityChallenges,
                                    style: textTheme.titleMedium?.copyWith(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  ...matchedChallenges.map(
                                    (c) => ListTile(
                                      leading: const Icon(Icons.emoji_events),
                                      title: Text(c.title),
                                      subtitle: Text(c.subtitle),
                                      onTap: () {
                                        Navigator.pop(sheetContext);
                                        navigationShell.goBranch(2);
                                      },
                                    ),
                                  ),
                                ],
                              ],
                            ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  void _showNotificationsSheet(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final nutritionState = context.read<NutritionCubit>().state;
    final challengesState = context.read<ChallengesCubit>().state;

    final items = <Map<String, String>>[];
    if (nutritionState is NutritionLoaded) {
      final log = nutritionState.dailyLog;
      if (log.meals.isEmpty) {
        items.add({
          'title': AppStrings.todaysMeals,
          'body': AppStrings.tipLogFirstMeal,
        });
      } else {
        items.add({
          'title':
              '${log.consumedCalories} / ${log.targets.dailyCalories} kcal logged',
          'body': nutritionState.dailyTip,
        });
      }
    }
    if (challengesState is ChallengesLoaded) {
      final joined = challengesState.myChallenges;
      if (joined.isNotEmpty) {
        items.add({
          'title': '${joined.length} active challenges',
          'body': 'Keep logging progress to earn bonus XP!',
        });
      }
    }

    showModalBottomSheet<void>(
      context: context,
      useRootNavigator: true,
      backgroundColor: colorScheme.surfaceContainer,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppStrings.notificationsTitle,
              style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            if (items.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: Text(
                  AppStrings.noNotifications,
                  style: textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              )
            else
              ...items.map(
                (item) => ListTile(
                  leading: Icon(
                    Icons.notifications_active_outlined,
                    color: colorScheme.primary,
                  ),
                  title: Text(item['title'] ?? ''),
                  subtitle: Text(item['body'] ?? ''),
                ),
              ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      extendBody: true,
      extendBodyBehindAppBar: false,
      appBar: _buildGlobalGlassAppBar(context),
      body: navigationShell,
      bottomNavigationBar: _buildGlassBottomNav(context),
    );
  }

  PreferredSizeWidget _buildGlobalGlassAppBar(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return PreferredSize(
      preferredSize: const Size.fromHeight(70),
      child: ClipRRect(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: colorScheme.surface.withValues(alpha: 0.75),
              border: Border(
                bottom: BorderSide(
                  color: colorScheme.outlineVariant.withValues(alpha: 0.3),
                ),
              ),
            ),
            child: SafeArea(
              child: Row(
                children: [
                  BlocBuilder<NutritionCubit, NutritionState>(
                    builder: (context, state) {
                      final photoUrl =
                          state is NutritionLoaded ? state.profile.photoUrl : null;
                      return Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          image: DecorationImage(
                            image: resolveUserAvatarProvider(photoUrl),
                            fit: BoxFit.cover,
                          ),
                        ),
                      );
                    },
                  ),
                  const SizedBox(width: 12),
                  Text(
                    AppStrings.appName,
                    style: textTheme.titleLarge?.copyWith(
                      color: colorScheme.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    icon: Icon(Icons.search, color: colorScheme.onSurfaceVariant),
                    onPressed: () => _showSearchSheet(context),
                  ),
                  IconButton(
                    icon: Icon(
                      Icons.notifications_none,
                      color: colorScheme.onSurfaceVariant,
                    ),
                    onPressed: () => _showNotificationsSheet(context),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildGlassBottomNav(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return ClipRRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
        child: Container(
          height: 85,
          decoration: BoxDecoration(
            color: colorScheme.surface.withValues(alpha: 0.85),
            border: Border(
              top: BorderSide(
                color: colorScheme.outlineVariant.withValues(alpha: 0.3),
              ),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(
                context,
                icon: Icons.home_outlined,
                activeIcon: Icons.home,
                label: AppStrings.navHome,
                index: 0,
              ),
              _buildNavItem(
                context,
                icon: Icons.chat_bubble_outline,
                activeIcon: Icons.chat_bubble,
                label: AppStrings.navAiChat,
                index: 1,
              ),
              _buildNavItem(
                context,
                icon: Icons.emoji_events_outlined,
                activeIcon: Icons.emoji_events,
                label: AppStrings.navChallenges,
                index: 2,
              ),
              _buildNavItem(
                context,
                icon: Icons.person_outline,
                activeIcon: Icons.person,
                label: AppStrings.navProfile,
                index: 3,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(
    BuildContext context, {
    required IconData icon,
    required IconData activeIcon,
    required String label,
    required int index,
  }) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final isActive = navigationShell.currentIndex == index;

    return InkWell(
      onTap: () => _onTap(index),
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isActive
              ? colorScheme.primary.withValues(alpha: 0.1)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              isActive ? activeIcon : icon,
              color:
                  isActive ? colorScheme.primary : colorScheme.onSurfaceVariant,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: textTheme.labelSmall?.copyWith(
                color:
                    isActive ? colorScheme.primary : colorScheme.onSurfaceVariant,
                fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
