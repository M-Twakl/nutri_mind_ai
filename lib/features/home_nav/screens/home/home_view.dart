import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nutri_mind_ai/core/localization/app_strings.dart';
import 'package:nutri_mind_ai/features/auth/presentation/cubit/auth_session_cubit.dart';
import 'package:nutri_mind_ai/features/home_nav/screens/home/ai_tip_card.dart';
import 'package:nutri_mind_ai/features/home_nav/screens/home/challenge_card.dart';
import 'package:nutri_mind_ai/features/home_nav/screens/home/progress_card.dart';
import 'package:nutri_mind_ai/features/home_nav/screens/home/scan_button.dart';
import 'package:nutri_mind_ai/features/nutrition/domain/entities/nutrition_entities.dart';
import 'package:nutri_mind_ai/features/nutrition/presentation/cubit/nutrition_cubit.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  String _getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return AppStrings.goodMorning;
    if (hour < 17) return AppStrings.goodAfternoon;
    return AppStrings.goodEvening;
  }

  Future<void> _showAddMealDialog(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return showDialog<void>(
      context: context,
      builder: (_) => _AddMealDialog(backgroundColor: colorScheme.surfaceContainer),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final authState = context.watch<AuthSessionCubit>().state;
    final authName =
        authState is AuthAuthenticated ? (authState.user.displayName ?? '') : '';

    return Scaffold(
      backgroundColor: colorScheme.surface,
      extendBody: true,
      floatingActionButton: const ScanButton(),
      body: BlocBuilder<NutritionCubit, NutritionState>(
        builder: (context, state) {
          final profile = state is NutritionLoaded ? state.profile : null;
          final dailyLog = state is NutritionLoaded
              ? state.dailyLog
              : DailyNutritionLog(dateKey: NutritionCubit.todayDateKey());
          final dailyTip = state is NutritionLoaded
              ? state.dailyTip
              : AppStrings.tipLogFirstMeal;

          final rawName = (profile != null && profile.displayName.isNotEmpty)
              ? profile.displayName
              : authName;
          final firstName = rawName.trim().isNotEmpty
              ? rawName.trim().split(' ').first
              : AppStrings.fallbackUserName;

          return ListView(
            padding: const EdgeInsets.only(
              top: 16,
              bottom: 120,
              left: 16,
              right: 16,
            ),
            children: [
              Text(
                '${_getGreeting()}, $firstName 👋',
                style: textTheme.headlineMedium?.copyWith(
                  color: colorScheme.onSurface,
                  fontWeight: FontWeight.bold,
                ),
              ).animate().fadeIn(duration: 500.ms).slideX(begin: -0.1),
              const SizedBox(height: 4),
              Text(
                AppStrings.reachGoalsToday,
                style: textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              )
                  .animate()
                  .fadeIn(delay: 100.ms, duration: 500.ms)
                  .slideX(begin: -0.1),
              const SizedBox(height: 24),
              ProgressCard(dailyLog: dailyLog)
                  .animate()
                  .fadeIn(delay: 200.ms, duration: 600.ms)
                  .slideY(begin: 0.1),
              const SizedBox(height: 24),
              AITipCard(tip: dailyTip)
                  .animate()
                  .fadeIn(delay: 300.ms, duration: 600.ms)
                  .slideY(begin: 0.1),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    AppStrings.todaysMeals,
                    style: textTheme.titleLarge?.copyWith(
                      color: colorScheme.onSurface,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () => _showAddMealDialog(context),
                    icon: const Icon(Icons.add),
                    label: const Text(AppStrings.addMeal),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              if (dailyLog.meals.isEmpty)
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: colorScheme.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: colorScheme.outlineVariant.withValues(alpha: 0.3),
                    ),
                  ),
                  child: Text(
                    AppStrings.noMealsLogged,
                    style: textTheme.bodyMedium?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                )
              else
                ...dailyLog.meals.map(
                  (meal) => Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    decoration: BoxDecoration(
                      color: colorScheme.surfaceContainerHighest,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color:
                            colorScheme.outlineVariant.withValues(alpha: 0.3),
                      ),
                    ),
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor:
                            colorScheme.primary.withValues(alpha: 0.15),
                        child: Icon(
                          meal.source == 'ai_scan'
                              ? Icons.auto_awesome
                              : Icons.restaurant,
                          color: colorScheme.primary,
                        ),
                      ),
                      title: Text(
                        meal.name,
                        style: textTheme.titleMedium?.copyWith(
                          color: colorScheme.onSurface,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      subtitle: Text(
                        '${meal.calories} kcal • P ${meal.proteinG}g • C ${meal.carbsG}g • F ${meal.fatG}g',
                        style: textTheme.labelMedium?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                      trailing: IconButton(
                        icon: Icon(
                          Icons.delete_outline,
                          color: colorScheme.error,
                        ),
                        onPressed: () async {
                          final ok =
                              await context.read<NutritionCubit>().deleteMeal(meal);
                          if (context.mounted && ok) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(AppStrings.mealDeleted),
                              ),
                            );
                          }
                        },
                      ),
                    ),
                  ),
                ),
              const SizedBox(height: 16),
              ChallengeCard(
                level: profile?.level ?? 1,
                xpInLevel: profile?.xpInCurrentLevel ?? 0,
                xpForNextLevel: profile?.xpForNextLevel ?? 500,
              )
                  .animate()
                  .fadeIn(delay: 400.ms, duration: 600.ms)
                  .slideY(begin: 0.1),
            ],
          );
        },
      ),
    );
  }
}

class _AddMealDialog extends StatefulWidget {
  final Color backgroundColor;

  const _AddMealDialog({required this.backgroundColor});

  @override
  State<_AddMealDialog> createState() => _AddMealDialogState();
}

class _AddMealDialogState extends State<_AddMealDialog> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _calCtrl = TextEditingController();
  final _protCtrl = TextEditingController(text: '0');
  final _carbCtrl = TextEditingController(text: '0');
  final _fatCtrl = TextEditingController(text: '0');

  @override
  void dispose() {
    _nameCtrl.dispose();
    _calCtrl.dispose();
    _protCtrl.dispose();
    _carbCtrl.dispose();
    _fatCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: widget.backgroundColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
      ),
      title: const Text(AppStrings.addMeal),
      content: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: _nameCtrl,
                decoration: const InputDecoration(
                  labelText: AppStrings.mealName,
                  hintText: AppStrings.mealNameHint,
                ),
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'Required' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _calCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: AppStrings.caloriesLabel,
                ),
                validator: (v) =>
                    (int.tryParse(v ?? '') == null) ? 'Enter a number' : null,
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _protCtrl,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: AppStrings.proteinLabel,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextFormField(
                      controller: _carbCtrl,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: AppStrings.carbsLabel,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextFormField(
                      controller: _fatCtrl,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: AppStrings.fatLabel,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () {
            FocusScope.of(context).unfocus();
            Navigator.of(context).pop();
          },
          child: const Text(AppStrings.cancel),
        ),
        ElevatedButton(
          onPressed: () async {
            if (!_formKey.currentState!.validate()) return;
            final meal = MealLog(
              id: '',
              name: _nameCtrl.text.trim(),
              calories: int.tryParse(_calCtrl.text.trim()) ?? 0,
              proteinG: int.tryParse(_protCtrl.text.trim()) ?? 0,
              carbsG: int.tryParse(_carbCtrl.text.trim()) ?? 0,
              fatG: int.tryParse(_fatCtrl.text.trim()) ?? 0,
              source: 'manual',
              createdAt: DateTime.now(),
            );
            final cubit = context.read<NutritionCubit>();
            final messenger = ScaffoldMessenger.of(context);
            FocusScope.of(context).unfocus();
            Navigator.of(context).pop();
            final ok = await cubit.logMeal(meal);
            if (ok) {
              messenger.showSnackBar(
                const SnackBar(content: Text(AppStrings.mealLoggedSuccess)),
              );
            }
          },
          child: const Text(AppStrings.saveMeal),
        ),
      ],
    );
  }
}
