import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nutri_mind_ai/core/helpers/theme/widgets/glass_card.dart';
import 'package:nutri_mind_ai/features/nutrition/presentation/cubit/nutrition_cubit.dart';

class WeeklyStreakCard extends StatelessWidget {
  const WeeklyStreakCard({super.key});

  static const List<String> _dayLabels = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final nutritionState = context.watch<NutritionCubit>().state;

    final loggedDates = nutritionState is NutritionLoaded
        ? nutritionState.profile.loggedDates.toSet()
        : <String>{};
    final hasTodayMeal = nutritionState is NutritionLoaded &&
        nutritionState.dailyLog.meals.isNotEmpty;

    final now = DateTime.now();
    final todayWeekday = now.weekday; // 1 (Mon) .. 7 (Sun)

    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.local_fire_department, color: colorScheme.secondary),
              const SizedBox(width: 8),
              Text(
                'Weekly Streak',
                style: textTheme.titleLarge?.copyWith(
                  color: colorScheme.onSurface,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(7, (index) {
              final weekday = index + 1;
              final date = now.subtract(Duration(days: todayWeekday - weekday));
              final dateKey = NutritionCubit.todayDateKey(date);
              final isToday = weekday == todayWeekday;
              final isCompleted =
                  loggedDates.contains(dateKey) || (isToday && hasTodayMeal);

              return StreakDay(
                day: _dayLabels[index],
                isCompleted: isCompleted,
                isActive: isToday && !isCompleted,
              );
            }),
          ),
        ],
      ),
    );
  }
}

class StreakDay extends StatelessWidget {
  final String day;
  final bool isCompleted;
  final bool isActive;

  const StreakDay({
    super.key,
    required this.day,
    this.isCompleted = false,
    this.isActive = false,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      children: [
        Text(
          day,
          style: textTheme.labelSmall?.copyWith(
            color: isActive ? colorScheme.primary : colorScheme.onSurfaceVariant,
            fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: isCompleted
                ? LinearGradient(
                    colors: [
                      colorScheme.primaryContainer,
                      colorScheme.secondary,
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  )
                : null,
            color: isActive
                ? colorScheme.primary.withValues(alpha: 0.16)
                : (!isCompleted ? colorScheme.surfaceContainerHighest : null),
            border: isCompleted
                ? null
                : Border.all(
                    color: isActive
                        ? colorScheme.primary.withValues(alpha: 0.6)
                        : colorScheme.outlineVariant.withValues(alpha: 0.5),
                  ),
            boxShadow: isCompleted
                ? [
                    BoxShadow(
                      color: colorScheme.primary.withValues(alpha: 0.3),
                      blurRadius: 10,
                    ),
                  ]
                : null,
          ),
          child: Icon(
            isCompleted ? Icons.check : (isActive ? Icons.directions_run : null),
            color: isCompleted ? colorScheme.onPrimary : colorScheme.primary,
            size: 18,
          ),
        ),
      ],
    );
  }
}
