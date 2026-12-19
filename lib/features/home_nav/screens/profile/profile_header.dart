import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nutri_mind_ai/core/helpers/theme/widgets/glass_card.dart';
import 'package:nutri_mind_ai/features/auth/presentation/cubit/auth_session_cubit.dart';
import 'package:nutri_mind_ai/features/home_nav/screens/profile/profile_sheets.dart';
import 'package:nutri_mind_ai/features/nutrition/presentation/cubit/nutrition_cubit.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final authState = context.watch<AuthSessionCubit>().state;
    final nutritionState = context.watch<NutritionCubit>().state;

    final authUser = authState is AuthAuthenticated ? authState.user : null;
    final profile =
        nutritionState is NutritionLoaded ? nutritionState.profile : null;

    final displayName = (profile?.displayName.isNotEmpty ?? false)
        ? profile!.displayName
        : (authUser?.displayName?.isNotEmpty ?? false)
            ? authUser!.displayName!
            : 'NutriMind User';

    final email = (profile?.email.isNotEmpty ?? false)
        ? profile!.email
        : (authUser?.email ?? '');

    final level = profile?.level ?? 1;
    final xpInLevel = profile?.xpInCurrentLevel ?? 0;
    final xpTarget = profile?.xpForNextLevel ?? 500;

    return GlassCard(
      child: Column(
        children: [
          Stack(
            alignment: Alignment.bottomRight,
            children: [
              Container(
                width: 120,
                height: 120,
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: [colorScheme.primaryContainer, colorScheme.secondary],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Container(
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    image: DecorationImage(
                      image: AssetImage('assets/images/profile.png'),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
              GestureDetector(
                onTap: () => showEditProfileSheet(context),
                child: Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: colorScheme.surface,
                    shape: BoxShape.circle,
                    border: Border.all(color: colorScheme.primary, width: 2),
                  ),
                  child: Icon(Icons.edit, color: colorScheme.primary, size: 16),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            displayName,
            style: textTheme.headlineMedium?.copyWith(
              color: colorScheme.onSurface,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            email,
            style: textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Level $level Explorer',
                style:
                    textTheme.labelMedium?.copyWith(color: colorScheme.primary),
              ),
              Text(
                '$xpInLevel / $xpTarget XP',
                style: textTheme.labelSmall
                    ?.copyWith(color: colorScheme.onSurfaceVariant),
              ),
            ],
          ),
          const SizedBox(height: 8),
          LinearProgressIndicator(
            value: xpTarget <= 0 ? 0.0 : (xpInLevel / xpTarget).clamp(0.0, 1.0),
            backgroundColor: colorScheme.surface,
            color: colorScheme.primary,
            minHeight: 8,
            borderRadius: BorderRadius.circular(4),
          ),
        ],
      ),
    );
  }
}
