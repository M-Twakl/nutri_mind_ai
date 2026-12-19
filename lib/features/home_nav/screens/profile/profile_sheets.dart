import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nutri_mind_ai/core/localization/app_strings.dart';
import 'package:nutri_mind_ai/features/nutrition/domain/entities/nutrition_entities.dart';
import 'package:nutri_mind_ai/features/nutrition/presentation/cubit/nutrition_cubit.dart';

Future<void> showEditProfileSheet(BuildContext context) {
  final colorScheme = Theme.of(context).colorScheme;
  return showModalBottomSheet<void>(
    context: context,
    useRootNavigator: true,
    isScrollControlled: true,
    backgroundColor: colorScheme.surfaceContainer,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (_) => const _EditProfileSheet(),
  );
}

class _EditProfileSheet extends StatefulWidget {
  const _EditProfileSheet();

  @override
  State<_EditProfileSheet> createState() => _EditProfileSheetState();
}

class _EditProfileSheetState extends State<_EditProfileSheet> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameCtrl;

  @override
  void initState() {
    super.initState();
    final state = context.read<NutritionCubit>().state;
    final currentName = state is NutritionLoaded
        ? state.profile.displayName
        : (FirebaseAuth.instance.currentUser?.displayName ?? '');
    _nameCtrl = TextEditingController(text: currentName);
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 20,
        bottom: MediaQuery.of(context).viewInsets.bottom + 24,
      ),
      child: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                AppStrings.editProfile,
                style: Theme.of(context)
                    .textTheme
                    .titleLarge
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _nameCtrl,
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
                  if (!_formKey.currentState!.validate()) return;
                  final nextName = _nameCtrl.text.trim();
                  final cubit = context.read<NutritionCubit>();
                  final messenger = ScaffoldMessenger.of(context);
                  FocusScope.of(context).unfocus();
                  Navigator.pop(context);

                  await FirebaseAuth.instance.currentUser
                      ?.updateDisplayName(nextName);
                  final ok = await cubit.updateProfileDetails(
                    displayName: nextName,
                  );
                  if (ok) {
                    messenger.showSnackBar(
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
  }
}

Future<void> showGoalsSheet(BuildContext context) {
  final colorScheme = Theme.of(context).colorScheme;
  return showModalBottomSheet<void>(
    context: context,
    useRootNavigator: true,
    isScrollControlled: true,
    backgroundColor: colorScheme.surfaceContainer,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (_) => const _GoalsSheet(),
  );
}

class _GoalsSheet extends StatefulWidget {
  const _GoalsSheet();

  @override
  State<_GoalsSheet> createState() => _GoalsSheetState();
}

class _GoalsSheetState extends State<_GoalsSheet> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _calCtrl;
  late final TextEditingController _protCtrl;
  late final TextEditingController _carbCtrl;
  late final TextEditingController _fatCtrl;
  late final NutritionTargets _current;

  @override
  void initState() {
    super.initState();
    final state = context.read<NutritionCubit>().state;
    _current = state is NutritionLoaded
        ? state.profile.targets
        : const NutritionTargets();
    _calCtrl = TextEditingController(text: '${_current.dailyCalories}');
    _protCtrl = TextEditingController(text: '${_current.proteinG}');
    _carbCtrl = TextEditingController(text: '${_current.carbsG}');
    _fatCtrl = TextEditingController(text: '${_current.fatG}');
  }

  @override
  void dispose() {
    _calCtrl.dispose();
    _protCtrl.dispose();
    _carbCtrl.dispose();
    _fatCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 20,
        bottom: MediaQuery.of(context).viewInsets.bottom + 24,
      ),
      child: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                AppStrings.goalsTitle,
                style: Theme.of(context)
                    .textTheme
                    .titleLarge
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _calCtrl,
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
                      controller: _protCtrl,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                          labelText: AppStrings.proteinLabel),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextFormField(
                      controller: _carbCtrl,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                          labelText: AppStrings.carbsLabel),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextFormField(
                      controller: _fatCtrl,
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
                  if (!_formKey.currentState!.validate()) return;
                  final nextTargets = NutritionTargets(
                    dailyCalories: int.tryParse(_calCtrl.text.trim()) ??
                        _current.dailyCalories,
                    proteinG: int.tryParse(_protCtrl.text.trim()) ??
                        _current.proteinG,
                    carbsG:
                        int.tryParse(_carbCtrl.text.trim()) ?? _current.carbsG,
                    fatG: int.tryParse(_fatCtrl.text.trim()) ?? _current.fatG,
                  );
                  final cubit = context.read<NutritionCubit>();
                  final messenger = ScaffoldMessenger.of(context);
                  FocusScope.of(context).unfocus();
                  Navigator.pop(context);

                  final ok = await cubit.updateTargets(nextTargets);
                  if (ok) {
                    messenger.showSnackBar(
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
  }
}

Future<void> showMeasurementsSheet(BuildContext context) {
  final colorScheme = Theme.of(context).colorScheme;
  return showModalBottomSheet<void>(
    context: context,
    useRootNavigator: true,
    isScrollControlled: true,
    backgroundColor: colorScheme.surfaceContainer,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (_) => const _MeasurementsSheet(),
  );
}

class _MeasurementsSheet extends StatefulWidget {
  const _MeasurementsSheet();

  @override
  State<_MeasurementsSheet> createState() => _MeasurementsSheetState();
}

class _MeasurementsSheetState extends State<_MeasurementsSheet> {
  late final TextEditingController _weightCtrl;
  late final TextEditingController _heightCtrl;
  late final TextEditingController _ageCtrl;
  late final UserMeasurements _current;
  late String _activity;

  @override
  void initState() {
    super.initState();
    final state = context.read<NutritionCubit>().state;
    _current = state is NutritionLoaded
        ? state.profile.measurements
        : const UserMeasurements();
    _weightCtrl = TextEditingController(text: '${_current.weightKg}');
    _heightCtrl = TextEditingController(text: '${_current.heightCm}');
    _ageCtrl = TextEditingController(text: '${_current.age}');
    _activity = _current.activityLevel;
  }

  @override
  void dispose() {
    _weightCtrl.dispose();
    _heightCtrl.dispose();
    _ageCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 20,
        bottom: MediaQuery.of(context).viewInsets.bottom + 24,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              AppStrings.measurementsTitle,
              style: Theme.of(context)
                  .textTheme
                  .titleLarge
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _weightCtrl,
                    keyboardType: TextInputType.number,
                    decoration:
                        const InputDecoration(labelText: AppStrings.weightKg),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    controller: _heightCtrl,
                    keyboardType: TextInputType.number,
                    decoration:
                        const InputDecoration(labelText: AppStrings.heightCm),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    controller: _ageCtrl,
                    keyboardType: TextInputType.number,
                    decoration:
                        const InputDecoration(labelText: AppStrings.ageLabel),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              value: _activity,
              decoration:
                  const InputDecoration(labelText: AppStrings.activityLevel),
              items: const ['Sedentary', 'Moderate', 'Active']
                  .map((lvl) => DropdownMenuItem(value: lvl, child: Text(lvl)))
                  .toList(),
              onChanged: (v) {
                if (v != null) setState(() => _activity = v);
              },
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                final next = UserMeasurements(
                  weightKg: double.tryParse(_weightCtrl.text.trim()) ??
                      _current.weightKg,
                  heightCm: double.tryParse(_heightCtrl.text.trim()) ??
                      _current.heightCm,
                  age: int.tryParse(_ageCtrl.text.trim()) ?? _current.age,
                  activityLevel: _activity,
                );
                final cubit = context.read<NutritionCubit>();
                final messenger = ScaffoldMessenger.of(context);
                FocusScope.of(context).unfocus();
                Navigator.pop(context);

                final ok = await cubit.updateProfileDetails(measurements: next);
                if (ok) {
                  messenger.showSnackBar(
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
    );
  }
}

Future<void> showPreferencesSheet(BuildContext context) {
  final colorScheme = Theme.of(context).colorScheme;
  return showModalBottomSheet<void>(
    context: context,
    useRootNavigator: true,
    isScrollControlled: true,
    backgroundColor: colorScheme.surfaceContainer,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (_) => const _PreferencesSheet(),
  );
}

class _PreferencesSheet extends StatefulWidget {
  const _PreferencesSheet();

  @override
  State<_PreferencesSheet> createState() => _PreferencesSheetState();
}

class _PreferencesSheetState extends State<_PreferencesSheet> {
  late final TextEditingController _allergiesCtrl;
  late String _dietType;

  @override
  void initState() {
    super.initState();
    final state = context.read<NutritionCubit>().state;
    final current = state is NutritionLoaded
        ? state.profile.preferences
        : const UserPreferences();
    _dietType = current.dietType;
    _allergiesCtrl = TextEditingController(text: current.allergies);
  }

  @override
  void dispose() {
    _allergiesCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 20,
        bottom: MediaQuery.of(context).viewInsets.bottom + 24,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              AppStrings.preferencesTitle,
              style: Theme.of(context)
                  .textTheme
                  .titleLarge
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              value: _dietType,
              decoration: const InputDecoration(labelText: AppStrings.dietType),
              items: const ['Balanced', 'High Protein', 'Keto', 'Vegan']
                  .map((d) => DropdownMenuItem(value: d, child: Text(d)))
                  .toList(),
              onChanged: (v) {
                if (v != null) setState(() => _dietType = v);
              },
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _allergiesCtrl,
              decoration: const InputDecoration(
                labelText: AppStrings.allergiesLabel,
                hintText: AppStrings.allergiesHint,
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                final next = UserPreferences(
                  dietType: _dietType,
                  allergies: _allergiesCtrl.text.trim(),
                );
                final cubit = context.read<NutritionCubit>();
                final messenger = ScaffoldMessenger.of(context);
                FocusScope.of(context).unfocus();
                Navigator.pop(context);

                final ok = await cubit.updateProfileDetails(preferences: next);
                if (ok) {
                  messenger.showSnackBar(
                    const SnackBar(
                      content: Text(AppStrings.preferencesUpdated),
                    ),
                  );
                }
              },
              child: const Text(AppStrings.saveChanges),
            ),
          ],
        ),
      ),
    );
  }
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
    useRootNavigator: true,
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
