import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import 'package:nutri_mind_ai/core/localization/app_strings.dart';
import 'package:nutri_mind_ai/features/home_nav/screens/chat/controller/chat_cubit.dart';
import 'package:nutri_mind_ai/features/home_nav/screens/profile/profile_header.dart';
import 'package:nutri_mind_ai/features/nutrition/domain/entities/nutrition_entities.dart';
import 'package:nutri_mind_ai/features/nutrition/presentation/cubit/nutrition_cubit.dart';
import 'package:nutri_mind_ai/models/chat_message.dart';

class ChatMessageBubble extends StatelessWidget {
  final ChatMessage message;

  const ChatMessageBubble({super.key, required this.message});

  Future<void> _logScannedMeal(BuildContext context) async {
    final estimate = message.mealEstimate;
    if (estimate == null || message.isMealLogged) return;

    final meal = MealLog(
      id: '',
      name: estimate.name,
      calories: estimate.calories,
      proteinG: estimate.proteinG,
      carbsG: estimate.carbsG,
      fatG: estimate.fatG,
      source: 'ai_scan',
      createdAt: DateTime.now(),
    );

    final ok = await context.read<NutritionCubit>().logMeal(meal);
    if (context.mounted && ok) {
      context.read<ChatCubit>().markMealAsLogged(message);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text(AppStrings.mealLoggedSuccess)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Row(
        mainAxisAlignment:
            message.isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!message.isUser) _buildAIAvatar(context),
          Flexible(
            child: Container(
              margin: EdgeInsets.only(
                left: message.isUser ? 48 : 16,
                right: message.isUser ? 16 : 48,
              ),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: message.isUser ? null : colorScheme.surfaceContainerHighest,
                gradient: message.isUser
                    ? LinearGradient(
                        colors: [
                          colorScheme.primaryContainer,
                          colorScheme.secondary,
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      )
                    : null,
                borderRadius: BorderRadius.circular(24).copyWith(
                  topLeft: !message.isUser ? const Radius.circular(0) : null,
                  topRight: message.isUser ? const Radius.circular(0) : null,
                ),
                border: message.isUser
                    ? null
                    : Border.all(
                        color: colorScheme.outlineVariant.withValues(alpha: 0.3),
                      ),
                boxShadow: [
                  BoxShadow(
                    color: message.isUser
                        ? colorScheme.primary.withValues(alpha: 0.2)
                        : Colors.black.withValues(alpha: 0.05),
                    blurRadius: 20,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (message.imageBytes != null) ...[
                    ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Image.memory(
                        message.imageBytes!,
                        width: 200,
                        height: 200,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(height: 12),
                  ],
                  message.isUser
                      ? Text(
                          message.text,
                          style: textTheme.bodyMedium?.copyWith(
                            color: colorScheme.onPrimary,
                            fontWeight: FontWeight.w600,
                          ),
                        )
                      : MarkdownBody(
                          data: message.text,
                          styleSheet: MarkdownStyleSheet(
                            p: textTheme.bodyMedium?.copyWith(
                              color: colorScheme.onSurface,
                              height: 1.5,
                            ),
                            strong: TextStyle(color: colorScheme.primary),
                            listBullet: TextStyle(color: colorScheme.primary),
                          ),
                        ),
                  if (!message.isUser && message.mealEstimate != null) ...[
                    const SizedBox(height: 16),
                    _MealEstimateCard(
                      estimate: message.mealEstimate!,
                      isLogged: message.isMealLogged,
                      onConfirm: () => _logScannedMeal(context),
                    ),
                  ],
                ],
              ),
            ),
          ),
          if (message.isUser) _buildUserAvatar(context),
        ],
      ),
    );
  }

  Widget _buildAIAvatar(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: colorScheme.surfaceContainerHighest,
        border: Border.all(color: colorScheme.primary.withValues(alpha: 0.2)),
        boxShadow: [
          BoxShadow(
            color: colorScheme.primary.withValues(alpha: 0.15),
            blurRadius: 15,
            offset: const Offset(0, 4),
          ),
        ],
        image: const DecorationImage(
          image: AssetImage('assets/images/vibe.png'),
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  Widget _buildUserAvatar(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final nutritionState = context.watch<NutritionCubit>().state;
    final photoUrl = nutritionState is NutritionLoaded
        ? nutritionState.profile.photoUrl
        : null;

    return Container(
      width: 32,
      height: 32,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: colorScheme.primary.withValues(alpha: 0.3)),
        image: DecorationImage(
          image: resolveUserAvatarProvider(photoUrl),
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}

class _MealEstimateCard extends StatelessWidget {
  final ScannedMealEstimate estimate;
  final bool isLogged;
  final VoidCallback onConfirm;

  const _MealEstimateCard({
    required this.estimate,
    required this.isLogged,
    required this.onConfirm,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: colorScheme.primary.withValues(alpha: 0.3),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            estimate.name,
            style: textTheme.titleSmall?.copyWith(
              color: colorScheme.onSurface,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '${estimate.calories} kcal • P ${estimate.proteinG}g • C ${estimate.carbsG}g • F ${estimate.fatG}g',
            style: textTheme.labelMedium?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: isLogged ? null : onConfirm,
              icon: Icon(
                isLogged ? Icons.check_circle : Icons.add_circle_outline,
                size: 18,
              ),
              label: Text(
                isLogged
                    ? AppStrings.mealAlreadyLogged
                    : AppStrings.confirmAndLogMeal,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
