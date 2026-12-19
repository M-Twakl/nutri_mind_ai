import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:nutri_mind_ai/features/home_nav/screens/profile/profile_sheets.dart';

class ActionBentoGrid extends StatelessWidget {
  const ActionBentoGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: BentoItem(
                icon: Icons.track_changes,
                color: colorScheme.primary,
                title: 'Goals',
                subtitle: 'Manage macros & targets',
                onTap: () => showGoalsSheet(context),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: BentoItem(
                icon: Icons.monitor_weight_outlined,
                color: colorScheme.secondary,
                title: 'Measurements',
                subtitle: 'Update body metrics',
                onTap: () => showMeasurementsSheet(context),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: BentoItem(
                icon: Icons.tune,
                color: colorScheme.tertiary,
                title: 'Preferences',
                subtitle: 'Dietary restrictions',
                onTap: () => showPreferencesSheet(context),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: BentoItem(
                icon: Icons.settings_outlined,
                color: colorScheme.outline,
                title: 'Settings',
                subtitle: 'App & account config',
                onTap: () => context.push('/settings'),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class BentoItem extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const BentoItem({
    super.key,
    required this.icon,
    required this.color,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(24),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: colorScheme.outlineVariant.withValues(alpha: 0.3),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color),
            ),
            const SizedBox(height: 16),
            Text(
              title,
              style:
                  textTheme.titleMedium?.copyWith(color: colorScheme.onSurface),
            ),
            const SizedBox(height: 4),
            Text(
              subtitle,
              style: textTheme.labelSmall
                  ?.copyWith(color: colorScheme.onSurfaceVariant),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
