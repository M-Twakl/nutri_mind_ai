import 'package:flutter/material.dart';
import 'package:nutri_mind_ai/features/home_nav/screens/profile/achievements_card.dart';
import 'package:nutri_mind_ai/features/home_nav/screens/profile/bento_grid.dart';
import 'package:nutri_mind_ai/features/home_nav/screens/profile/logout_card.dart';
import 'package:nutri_mind_ai/features/home_nav/screens/profile/profile_header.dart';
import 'package:nutri_mind_ai/features/home_nav/screens/profile/week_streak.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme
        .of(context)
        .colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.background,
      body: ListView(
        padding: const EdgeInsets.only(
          top: 100,
          bottom: 120,
          left: 16,
          right: 16,
        ),
        children: const [
          ProfileHeader(),
          SizedBox(height: 16),
          WeeklyStreakCard(),
          SizedBox(height: 16),
          ActionBentoGrid(),
          SizedBox(height: 16),
          AchievementsCard(),
          SizedBox(height: 16),
          SupportAndLogoutCard(),
        ],
      ),
    );
  }
}