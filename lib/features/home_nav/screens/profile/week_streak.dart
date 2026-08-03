import 'package:flutter/material.dart';
import 'package:nutri_mind_ai/core/helpers/theme/widgets/glass_card.dart';

class WeeklyStreakCard extends StatelessWidget {
  const WeeklyStreakCard({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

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
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              StreakDay(day: 'M', isCompleted: true),
              StreakDay(day: 'T', isCompleted: true),
              StreakDay(day: 'W', isActive: true),
              StreakDay(day: 'T'),
              StreakDay(day: 'F'),
            ],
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
        Text(day, style: textTheme.labelSmall?.copyWith(color: colorScheme.onSurfaceVariant)),
        const SizedBox(height: 8),
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: isCompleted ? LinearGradient(
              colors: [colorScheme.primaryContainer, colorScheme.secondary],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ) : null,
            color: isActive ? colorScheme.primary.withOpacity(0.2) : (!isCompleted ? colorScheme.surfaceVariant : null),
            border: isActive ? Border.all(color: colorScheme.primary.withOpacity(0.5)) : null,
            boxShadow: isCompleted
                ? [BoxShadow(color: colorScheme.primary.withOpacity(0.3), blurRadius: 10)]
                : null,
          ),
          child: Icon(
            isCompleted ? Icons.check : (isActive ? Icons.directions_run : null),
            color: isCompleted ? colorScheme.surface : colorScheme.primary,
            size: 20,
          ),
        ),
      ],
    );
  }
}