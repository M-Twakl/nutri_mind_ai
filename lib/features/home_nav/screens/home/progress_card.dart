import 'package:flutter/material.dart';
import 'package:nutri_mind_ai/core/localization/app_strings.dart';
import 'package:nutri_mind_ai/features/home_nav/screens/home/macro_indicator.dart';
import 'package:nutri_mind_ai/features/nutrition/domain/entities/nutrition_entities.dart';

class ProgressCard extends StatelessWidget {
  final DailyNutritionLog dailyLog;

  const ProgressCard({super.key, required this.dailyLog});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    final targetCalories = dailyLog.targets.dailyCalories;
    final progressValue = targetCalories <= 0
        ? 0.0
        : (dailyLog.consumedCalories / targetCalories).clamp(0.0, 1.0);

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: colorScheme.outlineVariant.withValues(alpha: 0.3),
        ),
        boxShadow: [
          BoxShadow(
            color: colorScheme.primary.withValues(alpha: 0.05),
            blurRadius: 30,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                AppStrings.todaysProgress,
                style: textTheme.headlineSmall?.copyWith(
                  color: colorScheme.onSurface,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Icon(Icons.local_fire_department, color: colorScheme.primary),
            ],
          ),
          const SizedBox(height: 32),
          Column(
            children: [
              SizedBox(
                height: 180,
                width: 180,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    SizedBox(
                      height: 180,
                      width: 180,
                      child: CircularProgressIndicator(
                        value: progressValue,
                        strokeWidth: 10,
                        backgroundColor:
                            colorScheme.primary.withValues(alpha: 0.12),
                        color: colorScheme.primary,
                        strokeCap: StrokeCap.round,
                      ),
                    ),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          '${dailyLog.consumedCalories}',
                          style: textTheme.headlineMedium?.copyWith(
                            color: colorScheme.primary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          '/ $targetCalories kcal',
                          style: textTheme.labelSmall?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),
              MacroIndicator(
                label: 'Protein',
                current: dailyLog.consumedProteinG,
                total: dailyLog.targets.proteinG,
                color: colorScheme.primary,
              ),
              const SizedBox(height: 16),
              MacroIndicator(
                label: 'Carbs',
                current: dailyLog.consumedCarbsG,
                total: dailyLog.targets.carbsG,
                color: colorScheme.secondary,
              ),
              const SizedBox(height: 16),
              MacroIndicator(
                label: 'Fat',
                current: dailyLog.consumedFatG,
                total: dailyLog.targets.fatG,
                color: colorScheme.tertiary,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
