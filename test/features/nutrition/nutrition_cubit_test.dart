import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nutri_mind_ai/core/error/failures.dart';
import 'package:nutri_mind_ai/core/localization/app_strings.dart';
import 'package:nutri_mind_ai/features/nutrition/domain/entities/nutrition_entities.dart';
import 'package:nutri_mind_ai/features/nutrition/domain/repositories/nutrition_repository.dart';
import 'package:nutri_mind_ai/features/nutrition/domain/usecases/nutrition_usecases.dart';
import 'package:nutri_mind_ai/features/nutrition/presentation/cubit/nutrition_cubit.dart';

class FakeNutritionRepository implements NutritionRepository {
  final _profileCtrl = StreamController<UserNutritionProfile>.broadcast();
  final _dailyCtrl = StreamController<DailyNutritionLog>.broadcast();

  final List<MealLog> loggedMeals = [];
  final List<MealLog> deletedMeals = [];
  NutritionTargets? lastUpdatedTargets;

  void emitProfile(UserNutritionProfile profile) => _profileCtrl.add(profile);
  void emitDailyLog(DailyNutritionLog log) => _dailyCtrl.add(log);

  @override
  Future<Either<Failure, void>> ensureUserProfile({
    required String uid,
    String? email,
    String? displayName,
  }) async =>
      const Right(null);

  @override
  Stream<UserNutritionProfile> watchUserProfile(String uid) =>
      _profileCtrl.stream;

  @override
  Stream<DailyNutritionLog> watchDailyLog(String uid, String dateKey) =>
      _dailyCtrl.stream;

  @override
  Future<Either<Failure, void>> logMeal({
    required String uid,
    required String dateKey,
    required MealLog meal,
  }) async {
    loggedMeals.add(meal);
    return const Right(null);
  }

  @override
  Future<Either<Failure, void>> deleteMeal({
    required String uid,
    required String dateKey,
    required MealLog meal,
  }) async {
    deletedMeals.add(meal);
    return const Right(null);
  }

  @override
  Future<Either<Failure, void>> updateTargets({
    required String uid,
    required String dateKey,
    required NutritionTargets targets,
  }) async {
    lastUpdatedTargets = targets;
    return const Right(null);
  }

  @override
  Future<Either<Failure, void>> updateProfileDetails({
    required String uid,
    String? displayName,
    String? photoUrl,
    UserMeasurements? measurements,
    UserPreferences? preferences,
  }) async =>
      const Right(null);

  Future<void> dispose() async {
    await _profileCtrl.close();
    await _dailyCtrl.close();
  }
}

void main() {
  late FakeNutritionRepository fakeRepo;
  late NutritionCubit cubit;

  setUp(() {
    fakeRepo = FakeNutritionRepository();
    cubit = NutritionCubit(
      repository: fakeRepo,
      logMealUseCase: LogMealUseCase(fakeRepo),
      deleteMealUseCase: DeleteMealUseCase(fakeRepo),
      updateTargetsUseCase: UpdateTargetsUseCase(fakeRepo),
    );
  });

  tearDown(() async {
    await cubit.close();
    await fakeRepo.dispose();
  });

  group('NutritionCubit', () {
    test('buildDailyTip returns appropriate guidance based on macros', () {
      const emptyLog = DailyNutritionLog(dateKey: '2026-12-18');
      expect(NutritionCubit.buildDailyTip(emptyLog), AppStrings.tipLogFirstMeal);

      final lowProteinLog = DailyNutritionLog(
        dateKey: '2026-12-18',
        targets: const NutritionTargets(dailyCalories: 2200, proteinG: 150),
        consumedCalories: 900,
        consumedProteinG: 40,
        consumedCarbsG: 150,
        meals: [
          MealLog(
            id: '1',
            name: 'Toast',
            calories: 300,
            proteinG: 10,
            carbsG: 50,
            fatG: 5,
            createdAt: DateTime(2026, 12, 18),
          ),
        ],
      );
      expect(
        NutritionCubit.buildDailyTip(lowProteinLog),
        AppStrings.tipNeedProtein,
      );
    });

    test('emits NutritionLoaded when profile and daily log stream emit',
        () async {
      await cubit.startWatching(
        uid: 'u1',
        email: 'alex@nutrimind.ai',
        displayName: 'Alex',
      );

      fakeRepo.emitProfile(const UserNutritionProfile(
        uid: 'u1',
        displayName: 'Alex',
        email: 'alex@nutrimind.ai',
        xp: 525,
        level: 2,
      ));
      fakeRepo.emitDailyLog(const DailyNutritionLog(
        dateKey: '2026-12-18',
        consumedCalories: 650,
        consumedProteinG: 45,
      ));

      await Future<void>.delayed(Duration.zero);

      expect(cubit.state, isA<NutritionLoaded>());
      final loaded = cubit.state as NutritionLoaded;
      expect(loaded.profile.displayName, 'Alex');
      expect(loaded.dailyLog.consumedCalories, 650);
    });

    test('logMeal and deleteMeal delegate to use cases when watching', () async {
      await cubit.startWatching(uid: 'u1');

      final meal = MealLog(
        id: 'm1',
        name: 'Salmon Bowl',
        calories: 550,
        proteinG: 40,
        carbsG: 50,
        fatG: 18,
        createdAt: DateTime(2026, 12, 18),
      );

      final logged = await cubit.logMeal(meal);
      expect(logged, isTrue);
      expect(fakeRepo.loggedMeals, [meal]);

      final deleted = await cubit.deleteMeal(meal);
      expect(deleted, isTrue);
      expect(fakeRepo.deletedMeals, [meal]);
    });
  });
}
