import 'package:flutter/material.dart';
import 'package:nutri_mind_ai/features/home_nav/screens/home/achievement_badge.dart';

class ChallengeCard extends StatelessWidget {
  const ChallengeCard({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: colorScheme.surfaceVariant,
        borderRadius: BorderRadius.circular(24),
        border: Border(top: BorderSide(color: Colors.white.withOpacity(0.05))),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Weekly Challenge',
                style: textTheme.titleLarge?.copyWith(color: colorScheme.onSurface),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: colorScheme.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: colorScheme.primary.withOpacity(0.2)),
                ),
                child: Text(
                  'Level 5',
                  style: textTheme.labelSmall?.copyWith(color: colorScheme.primary),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('XP Progress', style: textTheme.labelSmall?.copyWith(color: colorScheme.onSurfaceVariant)),
              Text('2,400 / 3,000 XP', style: textTheme.labelSmall?.copyWith(color: colorScheme.onSurfaceVariant)),
            ],
          ),
          const SizedBox(height: 8),
          LinearProgressIndicator(
            value: 2400 / 3000,
            backgroundColor: colorScheme.surface,
            color: colorScheme.secondary,
            minHeight: 12,
            borderRadius: BorderRadius.circular(6),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              AchievementBadge(
                icon: Icons.local_fire_department,
                color: colorScheme.primary,
                isActive: true,
              ),
              const SizedBox(width: 12),
              AchievementBadge(
                icon: Icons.emoji_events,
                color: colorScheme.secondary,
                isActive: true,
              ),
              const SizedBox(width: 12),
              AchievementBadge(
                icon: Icons.workspace_premium,
                color: colorScheme.onSurfaceVariant,
                isActive: false,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
