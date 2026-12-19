import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nutri_mind_ai/core/localization/app_strings.dart';
import 'package:nutri_mind_ai/features/auth/presentation/cubit/auth_session_cubit.dart';
import 'package:nutri_mind_ai/features/challenges/domain/entities/challenge_entity.dart';
import 'package:nutri_mind_ai/features/challenges/presentation/cubit/challenges_cubit.dart';

class ChallengesScreen extends StatefulWidget {
  const ChallengesScreen({super.key});

  @override
  State<ChallengesScreen> createState() => _ChallengesScreenState();
}

class _ChallengesScreenState extends State<ChallengesScreen> {
  int _selectedTabIndex = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final challengesCubit = context.read<ChallengesCubit>();
      final authState = context.read<AuthSessionCubit>().state;
      if (challengesCubit.state is ChallengesInitial &&
          authState is AuthAuthenticated) {
        challengesCubit.startWatching(authState.user.uid);
      }
    });
  }

  IconData _categoryIcon(String category) {
    switch (category) {
      case 'hydration':
        return Icons.water_drop;
      case 'chef':
        return Icons.restaurant_menu;
      case 'fitness':
        return Icons.directions_run;
      default:
        return Icons.local_fire_department;
    }
  }

  Color _categoryColor(BuildContext context, String category) {
    final colorScheme = Theme.of(context).colorScheme;
    switch (category) {
      case 'hydration':
        return colorScheme.secondary;
      case 'chef':
        return colorScheme.tertiary;
      default:
        return colorScheme.primary;
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      body: BlocBuilder<ChallengesCubit, ChallengesState>(
        builder: (context, state) {
          if (state is ChallengesLoading || state is ChallengesInitial) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is ChallengesError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      state.message,
                      textAlign: TextAlign.center,
                      style: textTheme.bodyMedium
                          ?.copyWith(color: colorScheme.error),
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: () {
                        final authState = context.read<AuthSessionCubit>().state;
                        if (authState is AuthAuthenticated) {
                          context
                              .read<ChallengesCubit>()
                              .startWatching(authState.user.uid);
                        }
                      },
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              ),
            );
          }

          final loaded = state as ChallengesLoaded;
          final displayed = _selectedTabIndex == 0
              ? loaded.myChallenges
              : loaded.communityChallenges;

          return ListView(
            padding: const EdgeInsets.only(
              top: 16,
              bottom: 120,
              left: 16,
              right: 16,
            ),
            children: [
              _buildSegmentedControl(context),
              const SizedBox(height: 24),
              Text(
                _selectedTabIndex == 0
                    ? AppStrings.activeChallenges
                    : AppStrings.communityChallenges,
                style: textTheme.titleLarge?.copyWith(
                  color: colorScheme.onSurface,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              if (displayed.isEmpty)
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: colorScheme.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(
                      color: colorScheme.outlineVariant.withValues(alpha: 0.3),
                    ),
                  ),
                  child: Column(
                    children: [
                      Text(
                        AppStrings.noJoinedChallenges,
                        style: textTheme.bodyMedium?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 12),
                      ElevatedButton(
                        onPressed: () => setState(() => _selectedTabIndex = 1),
                        child: const Text(AppStrings.communityTab),
                      ),
                    ],
                  ),
                )
              else
                ...displayed.map(
                  (challenge) => Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: _buildChallengeCard(context, challenge),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildSegmentedControl(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: colorScheme.outlineVariant.withValues(alpha: 0.3),
        ),
      ),
      child: Row(
        children: [
          Expanded(child: _buildTab(context, 0, AppStrings.myChallenges)),
          Expanded(child: _buildTab(context, 1, AppStrings.communityTab)),
        ],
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
          color: isActive
              ? colorScheme.primary.withValues(alpha: 0.12)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isActive
                ? colorScheme.primary.withValues(alpha: 0.5)
                : Colors.transparent,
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

  Widget _buildChallengeCard(BuildContext context, ChallengeEntity challenge) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final accent = _categoryColor(context, challenge.category);
    final icon = _categoryIcon(challenge.category);

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: challenge.isJoined
              ? accent.withValues(alpha: 0.45)
              : colorScheme.outlineVariant.withValues(alpha: 0.3),
          width: challenge.isJoined ? 1.5 : 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: accent.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(icon, color: accent, size: 30),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      challenge.title,
                      style: textTheme.titleLarge?.copyWith(
                        color: colorScheme.onSurface,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      challenge.subtitle,
                      style: textTheme.bodyMedium?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            challenge.description,
            style: textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurfaceVariant,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${challenge.currentProgress} / ${challenge.targetValue}',
                style: textTheme.labelMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
              Text(
                '${challenge.progressPercent}%',
                style: textTheme.labelMedium?.copyWith(
                  color: accent,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          LinearProgressIndicator(
            value: challenge.progressRatio,
            backgroundColor: colorScheme.surface,
            color: accent,
            minHeight: 8,
            borderRadius: BorderRadius.circular(4),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.people_outline,
                    size: 16,
                    color: colorScheme.onSurfaceVariant,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    '${challenge.participantCount} joined • ${challenge.daysLeft}d left',
                    style: textTheme.labelSmall?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: accent.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  '+${challenge.xpReward} XP',
                  style: textTheme.labelSmall?.copyWith(
                    color: accent,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              if (!challenge.isJoined)
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => context
                        .read<ChallengesCubit>()
                        .joinChallenge(challenge.id),
                    child: const Text(AppStrings.joinChallenge),
                  ),
                )
              else ...[
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: challenge.isCompleted
                        ? null
                        : () => context
                            .read<ChallengesCubit>()
                            .logProgress(challenge),
                    icon: Icon(
                      challenge.isCompleted
                          ? Icons.check_circle
                          : Icons.add_task,
                      size: 18,
                    ),
                    label: Text(
                      challenge.isCompleted
                          ? AppStrings.completedLabel
                          : AppStrings.logProgress,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                OutlinedButton(
                  onPressed: () => context
                      .read<ChallengesCubit>()
                      .leaveChallenge(challenge.id),
                  child: const Text(AppStrings.leaveChallenge),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}
