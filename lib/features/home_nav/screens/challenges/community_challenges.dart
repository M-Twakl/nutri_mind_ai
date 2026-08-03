import 'package:flutter/material.dart';

class CommunityChallengesList extends StatelessWidget {
  const CommunityChallengesList({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return SizedBox(
      height: 220,
      child: ListView(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        children: [
          CommunityCard(
            title: 'Hydration Hero',
            subtitle: 'Drink 2L water daily',
            icon: Icons.water_drop,
            progressLabel: '8/10 days',
            progressValue: 0.8,
            joined: '1.2k joined',
            reward: '250 XP',
            color: colorScheme.secondary,
          ),
          const SizedBox(width: 16),
          const CommunityCard(
            title: 'Balanced Chef',
            subtitle: 'Create 3 unique recipes',
            icon: Icons.restaurant_menu,
            progressLabel: '1/3',
            progressValue: 0.33,
            joined: '1.3k joined',
            reward: '300 XP',
            color: Color(0xFF4AE176),
          ),
          const SizedBox(width: 16),
          CommunityCard(
            title: 'Workout Warrior',
            subtitle: 'Complete 4 sessions',
            icon: Icons.directions_run,
            progressLabel: '2/4',
            progressValue: 0.5,
            joined: '6.6k joined',
            reward: '400 XP',
            color: colorScheme.primary,
          ),
        ],
      ),
    );
  }
}

class CommunityCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final String progressLabel;
  final double progressValue;
  final String joined;
  final String reward;
  final Color color;

  const CommunityCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.progressLabel,
    required this.progressValue,
    required this.joined,
    required this.reward,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      width: 260,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: colorScheme.surfaceVariant.withOpacity(0.6),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  title,
                  style: textTheme.titleMedium?.copyWith(
                    color: colorScheme.onSurface,
                    fontWeight: FontWeight.bold,
                  ),
                  maxLines: 2,
                ),
              ),
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: color, size: 20),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            subtitle,
            style: textTheme.labelMedium?.copyWith(color: colorScheme.onSurfaceVariant),
          ),
          const Spacer(),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(progressLabel, style: textTheme.labelSmall?.copyWith(color: colorScheme.onSurfaceVariant)),
            ],
          ),
          const SizedBox(height: 6),
          LinearProgressIndicator(
            value: progressValue,
            backgroundColor: colorScheme.surface,
            color: color,
            minHeight: 6,
            borderRadius: BorderRadius.circular(3),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(Icons.people, color: colorScheme.onSurfaceVariant, size: 14),
                  const SizedBox(width: 4),
                  Text(joined, style: textTheme.labelSmall?.copyWith(color: colorScheme.onSurfaceVariant)),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: color.withOpacity(0.3)),
                ),
                child: Text(
                  reward,
                  style: textTheme.labelSmall?.copyWith(color: color, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}