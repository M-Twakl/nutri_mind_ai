import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:nutri_mind_ai/features/home_nav/screens/home/ai_tip_card.dart';
import 'package:nutri_mind_ai/features/home_nav/screens/home/challenge_card.dart';
import 'package:nutri_mind_ai/features/home_nav/screens/home/progress_card.dart';
import 'package:nutri_mind_ai/features/home_nav/screens/home/scan_button.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  String _getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good Morning';
    if (hour < 17) return 'Good Afternoon';
    return 'Good Evening';
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      extendBody: true,
      floatingActionButton: const ScanButton(),
      body: ListView(
        padding: const EdgeInsets.only(
          top: 100,
          bottom: 120,
          left: 16,
          right: 16,
        ),
        children: [
          Text(
            '${_getGreeting()}, Mohamed 👋',
            style: textTheme.headlineMedium?.copyWith(
              color: colorScheme.onSurface,
              fontWeight: FontWeight.bold,
            ),
          ).animate().fadeIn(duration: 500.ms).slideX(begin: -0.1),

          const SizedBox(height: 4),

          Text(
            "Let's reach your goals today.",
            style: textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ).animate().fadeIn(delay: 100.ms, duration: 500.ms).slideX(begin: -0.1),

          const SizedBox(height: 32),

          const ProgressCard()
              .animate()
              .fadeIn(delay: 200.ms, duration: 600.ms)
              .slideY(begin: 0.1),

          const SizedBox(height: 24),

          const AITipCard()
              .animate()
              .fadeIn(delay: 300.ms, duration: 600.ms)
              .slideY(begin: 0.1),

          const SizedBox(height: 24),

          const ChallengeCard()
              .animate()
              .fadeIn(delay: 400.ms, duration: 600.ms)
              .slideY(begin: 0.1),
        ],
      ),
    );
  }
}