import 'package:flutter/material.dart';
import 'package:nutri_mind_ai/core/localization/app_strings.dart';
import 'package:nutri_mind_ai/features/home_nav/screens/home/achievement_badge.dart';

class ChallengeCard extends StatelessWidget {
  final int level;
  final int xpInLevel;
  final int xpForNextLevel;

  const ChallengeCard({
    super.key,
    this.level = 1,
    this.xpInLevel = 0,
    this.xpForNextLevel = 500,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final progress = xpForNextLevel <= 0
        ? 0.0
        : (xpInLevel / xpForNextLevel).clamp(0.0, 1.0);

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: colorScheme.outlineVariant.withValues(alpha: 0.3),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                AppStrings.weeklyChallenge,
                style:
                    textTheme.titleLarge?.copyWith(color: colorScheme.onSurface),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: colorScheme.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                  border:
                      Border.all(color: colorScheme.primary.withValues(alpha: 0.2)),
                ),
                child: Text(
                  'Level $level',
                  style: textTheme.labelSmall
                      ?.copyWith(color: colorScheme.primary),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                AppStrings.xpProgress,
                style: textTheme.labelSmall
                    ?.copyWith(color: colorScheme.onSurfaceVariant),
              ),
              Text(
                '$xpInLevel / $xpForNextLevel XP',
                style: textTheme.labelSmall
                    ?.copyWith(color: colorScheme.onSurfaceVariant),
              ),
            ],
          ),
          const SizedBox(height: 8),
          LinearProgressIndicator(
            value: progress,
            backgroundColor: colorScheme.secondary.withValues(alpha: 0.15),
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
                isActive: xpInLevel > 0 || level > 1,
              ),
              const SizedBox(width: 12),
              AchievementBadge(
                icon: Icons.emoji_events,
                color: colorScheme.secondary,
                isActive: level >= 2,
              ),
              const SizedBox(width: 12),
              AchievementBadge(
                icon: Icons.workspace_premium,
                color: colorScheme.onSurfaceVariant,
                isActive: level >= 5,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
