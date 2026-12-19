import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nutri_mind_ai/core/localization/app_strings.dart';
import 'package:nutri_mind_ai/features/nutrition/domain/entities/nutrition_entities.dart';
import 'package:nutri_mind_ai/features/nutrition/presentation/cubit/nutrition_cubit.dart';

Future<void> showEditProfileSheet(BuildContext context) async {
  final cubit = context.read<NutritionCubit>();
  final state = cubit.state;
  final currentName = state is NutritionLoaded
      ? state.profile.displayName
      : (FirebaseAuth.instance.currentUser?.displayName ?? '');

  final nameCtrl = TextEditingController(text: currentName);
  final formKey = GlobalKey<FormState>();
  final colorScheme = Theme.of(context).colorScheme;

  await showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: colorScheme.surfaceContainer,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (sheetCtx) => Padding(
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 20,
        bottom: MediaQuery.of(sheetCtx).viewInsets.bottom + 24,
      ),
      child: Form(
        key: formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              AppStrings.editProfile,
              style: Theme.of(sheetCtx)
                  .textTheme
                  .titleLarge
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: nameCtrl,
              decoration: const InputDecoration(
                labelText: AppStrings.fullName,
                prefixIcon: Icon(Icons.person_outline),
              ),
              validator: (v) => (v == null || v.trim().isEmpty)
                  ? AppStrings.fullNameRequired
                  : null,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                if (!formKey.currentState!.validate()) return;
                final nextName = nameCtrl.text.trim();
                await FirebaseAuth.instance.currentUser
                    ?.updateDisplayName(nextName);
                final ok = await cubit.updateProfileDetails(
                  displayName: nextName,
                );
                if (sheetCtx.mounted) Navigator.pop(sheetCtx);
                if (context.mounted && ok) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text(AppStrings.profileUpdated)),
                  );
                }
              },
              child: const Text(AppStrings.saveChanges),
            ),
          ],
        ),
      ),
    ),
  );

  nameCtrl.dispose();
}

Future<void> showGoalsSheet(BuildContext context) async {
  final cubit = context.read<NutritionCubit>();
  final state = cubit.state;
  final current = state is NutritionLoaded
      ? state.profile.targets
      : const NutritionTargets();

  final calCtrl = TextEditingController(text: '${current.dailyCalories}');
  final protCtrl = TextEditingController(text: '${current.proteinG}');
  final carbCtrl = TextEditingController(text: '${current.carbsG}');
  final fatCtrl = TextEditingController(text: '${current.fatG}');
  final formKey = GlobalKey<FormState>();
  final colorScheme = Theme.of(context).colorScheme;

  await showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: colorScheme.surfaceContainer,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (sheetCtx) => Padding(
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 20,
        bottom: MediaQuery.of(sheetCtx).viewInsets.bottom + 24,
      ),
      child: Form(
        key: formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              AppStrings.goalsTitle,
              style: Theme.of(sheetCtx)
                  .textTheme
                  .titleLarge
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: calCtrl,
              keyboardType: TextInputType.number,
              decoration:
                  const InputDecoration(labelText: AppStrings.caloriesLabel),
              validator: (v) =>
                  (int.tryParse(v ?? '') == null) ? 'Enter a number' : null,
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: protCtrl,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                        labelText: AppStrings.proteinLabel),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: TextFormField(
                    controller: carbCtrl,
                    keyboardType: TextInputType.number,
                    decoration:
                        const InputDecoration(labelText: AppStrings.carbsLabel),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: TextFormField(
                    controller: fatCtrl,
                    keyboardType: TextInputType.number,
                    decoration:
                        const InputDecoration(labelText: AppStrings.fatLabel),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                if (!formKey.currentState!.validate()) return;
                final nextTargets = NutritionTargets(
                  dailyCalories:
                      int.tryParse(calCtrl.text.trim()) ?? current.dailyCalories,
                  proteinG:
                      int.tryParse(protCtrl.text.trim()) ?? current.proteinG,
                  carbsG: int.tryParse(carbCtrl.text.trim()) ?? current.carbsG,
                  fatG: int.tryParse(fatCtrl.text.trim()) ?? current.fatG,
                );
                final ok = await cubit.updateTargets(nextTargets);
                if (sheetCtx.mounted) Navigator.pop(sheetCtx);
                if (context.mounted && ok) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text(AppStrings.goalsUpdated)),
                  );
                }
              },
              child: const Text(AppStrings.saveChanges),
            ),
          ],
        ),
      ),
    ),
  );

  calCtrl.dispose();
  protCtrl.dispose();
  carbCtrl.dispose();
  fatCtrl.dispose();
}

Future<void> showMeasurementsSheet(BuildContext context) async {
  final cubit = context.read<NutritionCubit>();
  final state = cubit.state;
  final current = state is NutritionLoaded
      ? state.profile.measurements
      : const UserMeasurements();

  final weightCtrl = TextEditingController(text: '${current.weightKg}');
  final heightCtrl = TextEditingController(text: '${current.heightCm}');
  final ageCtrl = TextEditingController(text: '${current.age}');
  String activity = current.activityLevel;
  final colorScheme = Theme.of(context).colorScheme;

  await showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: colorScheme.surfaceContainer,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (sheetCtx) => StatefulBuilder(
      builder: (sheetCtx, setModalState) => Padding(
        padding: EdgeInsets.only(
          left: 20,
          right: 20,
          top: 20,
          bottom: MediaQuery.of(sheetCtx).viewInsets.bottom + 24,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              AppStrings.measurementsTitle,
              style: Theme.of(sheetCtx)
                  .textTheme
                  .titleLarge
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: weightCtrl,
                    keyboardType: TextInputType.number,
                    decoration:
                        const InputDecoration(labelText: AppStrings.weightKg),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    controller: heightCtrl,
                    keyboardType: TextInputType.number,
                    decoration:
                        const InputDecoration(labelText: AppStrings.heightCm),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    controller: ageCtrl,
                    keyboardType: TextInputType.number,
                    decoration:
                        const InputDecoration(labelText: AppStrings.ageLabel),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              value: activity,
              decoration:
                  const InputDecoration(labelText: AppStrings.activityLevel),
              items: const ['Sedentary', 'Moderate', 'Active']
                  .map((lvl) => DropdownMenuItem(value: lvl, child: Text(lvl)))
                  .toList(),
              onChanged: (v) {
                if (v != null) setModalState(() => activity = v);
              },
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                final next = UserMeasurements(
                  weightKg:
                      double.tryParse(weightCtrl.text.trim()) ?? current.weightKg,
                  heightCm:
                      double.tryParse(heightCtrl.text.trim()) ?? current.heightCm,
                  age: int.tryParse(ageCtrl.text.trim()) ?? current.age,
                  activityLevel: activity,
                );
                final ok =
                    await cubit.updateProfileDetails(measurements: next);
                if (sheetCtx.mounted) Navigator.pop(sheetCtx);
                if (context.mounted && ok) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(AppStrings.measurementsUpdated),
                    ),
                  );
                }
              },
              child: const Text(AppStrings.saveChanges),
            ),
          ],
        ),
      ),
    ),
  );

  weightCtrl.dispose();
  heightCtrl.dispose();
  ageCtrl.dispose();
}

Future<void> showPreferencesSheet(BuildContext context) async {
  final cubit = context.read<NutritionCubit>();
  final state = cubit.state;
  final current = state is NutritionLoaded
      ? state.profile.preferences
      : const UserPreferences();

  String dietType = current.dietType;
  final allergiesCtrl = TextEditingController(text: current.allergies);
  final colorScheme = Theme.of(context).colorScheme;

  await showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: colorScheme.surfaceContainer,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (sheetCtx) => StatefulBuilder(
      builder: (sheetCtx, setModalState) => Padding(
        padding: EdgeInsets.only(
          left: 20,
          right: 20,
          top: 20,
          bottom: MediaQuery.of(sheetCtx).viewInsets.bottom + 24,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              AppStrings.preferencesTitle,
              style: Theme.of(sheetCtx)
                  .textTheme
                  .titleLarge
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              value: dietType,
              decoration: const InputDecoration(labelText: AppStrings.dietType),
              items: const ['Balanced', 'High Protein', 'Keto', 'Vegan']
                  .map((d) => DropdownMenuItem(value: d, child: Text(d)))
                  .toList(),
              onChanged: (v) {
                if (v != null) setModalState(() => dietType = v);
              },
            ),
            const SizedBox(height: 12),
            TextField(
              controller: allergiesCtrl,
              decoration: const InputDecoration(
                labelText: AppStrings.allergiesLabel,
                hintText: AppStrings.allergiesHint,
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                final next = UserPreferences(
                  dietType: dietType,
                  allergies: allergiesCtrl.text.trim(),
                );
                final ok = await cubit.updateProfileDetails(preferences: next);
                if (sheetCtx.mounted) Navigator.pop(sheetCtx);
                if (context.mounted && ok) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text(AppStrings.preferencesUpdated)),
                  );
                }
              },
              child: const Text(AppStrings.saveChanges),
            ),
          ],
        ),
      ),
    ),
  );

  allergiesCtrl.dispose();
}

void showSupportFaqSheet(BuildContext context) {
  final colorScheme = Theme.of(context).colorScheme;
  final textTheme = Theme.of(context).textTheme;

  const faqs = [
    (
      'How does AI meal scanning work?',
      'Tap Scan Food on Home or the photo icon in AI Chat. Gemini 2.5 Flash estimates calories and macros, and you can tap Confirm & Log Meal to save it to your daily tracker.'
    ),
    (
      'How do Community Challenges award XP?',
      'Join any challenge in the Challenges tab and log your progress. Completing a challenge automatically adds its XP reward to your profile.'
    ),
    (
      'Can I customize my daily calorie & macro goals?',
      'Yes! Open Profile → Goals to adjust your daily calorie, protein, carbs, and fat targets.'
    ),
  ];

  showModalBottomSheet<void>(
    context: context,
    backgroundColor: colorScheme.surfaceContainer,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (_) => Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppStrings.faqTitle,
            style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          ...faqs.map(
            (faq) => ExpansionTile(
              title: Text(faq.$1, style: textTheme.titleSmall),
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                  child: Text(
                    faq.$2,
                    style: textTheme.bodyMedium?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}
