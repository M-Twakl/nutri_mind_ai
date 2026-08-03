import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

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
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: BentoItem(
                icon: Icons.monitor_weight_outlined,
                color: colorScheme.secondary,
                title: 'Measurements',
                subtitle: 'Update body metrics',
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            const Expanded(
              child: BentoItem(
                icon: Icons.tune,
                color: Color(0xFF4AE176),
                title: 'Preferences',
                subtitle: 'Dietary restrictions',
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: BentoItem(
                icon: Icons.settings_outlined,
                color: colorScheme.outline,
                title: 'Settings',
                subtitle: 'App & account config',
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

  const BentoItem({
    super.key,
    required this.icon,
    required this.color,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return InkWell(
      onTap: () {
        context.push('/settings');
      },
      borderRadius: BorderRadius.circular(24),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: colorScheme.surfaceVariant,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: Colors.white.withOpacity(0.05)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color),
            ),
            const SizedBox(height: 16),
            Text(title, style: textTheme.titleMedium?.copyWith(color: colorScheme.onSurface)),
            const SizedBox(height: 4),
            Text(
              subtitle,
              style: textTheme.labelSmall?.copyWith(color: colorScheme.onSurfaceVariant),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}