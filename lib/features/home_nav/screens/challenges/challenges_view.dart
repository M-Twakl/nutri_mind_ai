
import 'package:flutter/material.dart';

class ChallengesScreen extends StatefulWidget {
  const ChallengesScreen({super.key});

  @override
  State<ChallengesScreen> createState() => _ChallengesScreenState();
}

class _ChallengesScreenState extends State<ChallengesScreen> {
  int _selectedTabIndex = 0;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: colorScheme.background,
      body: ListView(
        padding: const EdgeInsets.only(
          top: 100,
          bottom: 120,
        ),
        children: [
          _buildSegmentedControl(context),
          const SizedBox(height: 32),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              'Current Progress',
              style: textTheme.titleLarge?.copyWith(
                color: colorScheme.onSurface,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: _buildActiveChallengeCard(context),
          ),
          const SizedBox(height: 32),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              'Community Challenges',
              style: textTheme.titleLarge?.copyWith(
                color: colorScheme.onSurface,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 16),
          _buildCommunityChallengesList(context),
        ],
      ),
    );
  }

  Widget _buildSegmentedControl(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: colorScheme.surfaceVariant,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.white.withOpacity(0.05)),
        ),
        child: Row(
          children: [
            Expanded(child: _buildTab(context, 0, 'My Challenges')),
            Expanded(child: _buildTab(context, 1, 'Community')),
          ],
        ),
      ),
    );
  }

  Widget _buildTab(BuildContext context, int index, String title) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final isActive = _selectedTabIndex == index;

    return GestureDetector(
      onTap: () => setState(() => _selectedTabIndex = index),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: isActive ? colorScheme.primary.withOpacity(0.1) : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isActive ? colorScheme.primary.withOpacity(0.5) : Colors.transparent,
          ),
        ),
        alignment: Alignment.center,
        child: Text(
          title,
          style: textTheme.labelMedium?.copyWith(
            color: isActive ? colorScheme.primary : colorScheme.onSurfaceVariant,
            fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ),
    );
  }

  Widget _buildActiveChallengeCard(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: colorScheme.surfaceVariant.withOpacity(0.5),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: colorScheme.primary.withOpacity(0.4), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: colorScheme.primary.withOpacity(0.05),
            blurRadius: 30,
            offset: const Offset(0, 10),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  color: colorScheme.surface,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.white.withOpacity(0.05)),
                  boxShadow: [
                    BoxShadow(color: colorScheme.primary.withOpacity(0.2), blurRadius: 20)
                  ],
                ),
                child: Icon(Icons.local_fire_department, color: colorScheme.primary, size: 36),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Weekly Macro Master',
                      style: textTheme.titleLarge?.copyWith(
                        color: colorScheme.onSurface,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Achieve daily fiber goal 5/7 days',
                      style: textTheme.bodyMedium?.copyWith(color: colorScheme.onSurfaceVariant),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text('71%', style: textTheme.labelMedium?.copyWith(color: colorScheme.onSurfaceVariant)),
            ],
          ),
          const SizedBox(height: 8),
          LinearProgressIndicator(
            value: 0.71,
            backgroundColor: colorScheme.surface,
            color: colorScheme.primary,
            minHeight: 8,
            borderRadius: BorderRadius.circular(4),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('2 Days Left', style: textTheme.labelMedium?.copyWith(color: colorScheme.onSurfaceVariant)),
              Row(
                children: [
                  Text('Reward: ', style: textTheme.labelMedium?.copyWith(color: colorScheme.onSurfaceVariant)),
                  Text('500 XP', style: textTheme.labelMedium?.copyWith(color: colorScheme.primary, fontWeight: FontWeight.bold)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            'Description: This weekly target helps optimize your daily fiber and protein intake. Meet all goals daily to',
            style: textTheme.bodyMedium?.copyWith(color: colorScheme.onSurfaceVariant, height: 1.5),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              _buildStackedAvatars(context),
              const SizedBox(width: 12),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: colorScheme.surfaceVariant,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.white.withOpacity(0.05)),
                ),
                child: Text(
                  'Meals Logged: 19',
                  style: textTheme.labelSmall?.copyWith(color: colorScheme.onSurface),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStackedAvatars(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    const double size = 28;
    const String avatarUrl = 'https://lh3.googleusercontent.com/aida-public/AB6AXuDR1SOd3t3E3QzzjyaBYVXvMQmwtZtUlSS7rn1JWXtCdOQ8HZID3PinSJcQ90O77bc9Ic2nymRXPDYzqw7TRCQ2nLIKuFLY4lBgKx5pdT5OWuE3mJnd2ZBsuwaLxeOnxHb9cXPMOgZy33xlN66-XTeAUp0Jh8-JsR2ExpxGjECBh4OxZ4wW9oJ9bYNcwV6Yzs2Xh8nEdsoGA-tK0S9F3zIHgpRCMsSXivaldSC-020qT5ZVg7Z13VDU5A';

    return SizedBox(
      width: size * 2.5,
      height: size,
      child: Stack(
        children: [
          Positioned(
            left: 0,
            child: CircleAvatar(radius: size / 2, backgroundImage: const NetworkImage(avatarUrl)),
          ),
          Positioned(
            left: size * 0.6,
            child: CircleAvatar(radius: size / 2, backgroundImage: const NetworkImage(avatarUrl)),
          ),
          Positioned(
            left: size * 1.2,
            child: CircleAvatar(radius: size / 2, backgroundImage: const NetworkImage(avatarUrl)),
          ),
          Positioned(
            left: size * 1.8,
            child: CircleAvatar(
              radius: size / 2,
              backgroundColor: colorScheme.primary,
              child: Text('XP', style: TextStyle(color: colorScheme.surface, fontSize: 10, fontWeight: FontWeight.bold)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCommunityChallengesList(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return SizedBox(
      height: 220,
      child: ListView(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        children: [
          _buildCommunityCard(
            context,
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
          _buildCommunityCard(
            context,
            title: 'Balanced Chef',
            subtitle: 'Create 3 unique recipes',
            icon: Icons.restaurant_menu,
            progressLabel: '1/3',
            progressValue: 0.33,
            joined: '1.3k joined',
            reward: '300 XP',
            color: const Color(0xFF4AE176),
          ),
          const SizedBox(width: 16),
          _buildCommunityCard(
            context,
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

  Widget _buildCommunityCard(
      BuildContext context, {
        required String title,
        required String subtitle,
        required IconData icon,
        required String progressLabel,
        required double progressValue,
        required String joined,
        required String reward,
        required Color color,
      }) {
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