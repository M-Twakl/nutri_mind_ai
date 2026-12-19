import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:nutri_mind_ai/core/helpers/theme/widgets/glass_card.dart';
import 'package:nutri_mind_ai/features/nutrition/presentation/cubit/nutrition_cubit.dart';

class AchievementsCard extends StatelessWidget {
  const AchievementsCard({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final nutritionState = context.watch<NutritionCubit>().state;
    final profile =
        nutritionState is NutritionLoaded ? nutritionState.profile : null;
    final dailyLog =
        nutritionState is NutritionLoaded ? nutritionState.dailyLog : null;

    final hasLoggedMeal = (dailyLog?.meals.isNotEmpty ?? false) || (profile?.xp ?? 0) > 0;
    final level = profile?.level ?? 1;

    return GlassCard(
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Achievements',
                  style: textTheme.titleLarge?.copyWith(color: colorScheme.onSurface, fontWeight: FontWeight.bold)),
              TextButton(
                onPressed: () => context.go('/challenges'),
                child: Text('View All', style: textTheme.labelMedium?.copyWith(color: colorScheme.primary)),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: AchievementBadge(icon: Icons.emoji_events, label: 'First Meal', isActive: hasLoggedMeal)),
              Expanded(child: AchievementBadge(icon: Icons.restaurant_menu, label: 'Macro Master', isActive: level >= 2)),
              Expanded(child: AchievementBadge(icon: Icons.directions_run, label: 'Marathoner', isActive: level >= 3)),
              Expanded(child: AchievementBadge(icon: Icons.psychology, label: 'Mindful Eater', isActive: level >= 5)),
            ],
          ),
        ],
      ),
    );
  }
}

class AchievementBadge extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isActive;

  const AchievementBadge({
    super.key,
    required this.icon,
    required this.label,
    required this.isActive,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      children: [
        Container(
          width: 64,
          height: 64,
          padding: const EdgeInsets.all(3),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: isActive ? LinearGradient(
              colors: [colorScheme.primaryContainer, colorScheme.secondary],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ) : null,
            color: isActive ? null : colorScheme.surfaceVariant,
            border: isActive ? null : Border.all(color: colorScheme.outline.withOpacity(0.3)),
            boxShadow: isActive ? [BoxShadow(color: colorScheme.primary.withOpacity(0.2), blurRadius: 15)] : null,
          ),
          child: Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: colorScheme.surface,
            ),
            child: Icon(
              icon,
              color: isActive ? colorScheme.primary : colorScheme.outlineVariant,
              size: 28,
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: textTheme.labelSmall?.copyWith(
            color: colorScheme.onSurfaceVariant,
            height: 1.2,
          ),
          textAlign: TextAlign.center,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }
}