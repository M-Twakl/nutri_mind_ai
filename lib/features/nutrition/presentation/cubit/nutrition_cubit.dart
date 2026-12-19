import 'dart:async';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nutri_mind_ai/core/localization/app_strings.dart';
import 'package:nutri_mind_ai/features/nutrition/domain/entities/nutrition_entities.dart';
import 'package:nutri_mind_ai/features/nutrition/domain/repositories/nutrition_repository.dart';
import 'package:nutri_mind_ai/features/nutrition/domain/usecases/nutrition_usecases.dart';

part 'nutrition_state.dart';

class NutritionCubit extends Cubit<NutritionState> {
  final NutritionRepository _repository;
  final LogMealUseCase _logMealUseCase;
  final DeleteMealUseCase _deleteMealUseCase;
  final UpdateTargetsUseCase _updateTargetsUseCase;

  StreamSubscription<UserNutritionProfile>? _profileSub;
  StreamSubscription<DailyNutritionLog>? _dailySub;

  String? _activeUid;
  UserNutritionProfile? _latestProfile;
  DailyNutritionLog? _latestDailyLog;

  NutritionCubit({
    required NutritionRepository repository,
    required LogMealUseCase logMealUseCase,
    required DeleteMealUseCase deleteMealUseCase,
    required UpdateTargetsUseCase updateTargetsUseCase,
  })  : _repository = repository,
        _logMealUseCase = logMealUseCase,
        _deleteMealUseCase = deleteMealUseCase,
        _updateTargetsUseCase = updateTargetsUseCase,
        super(const NutritionInitial());

  static String todayDateKey([DateTime? now]) {
    final d = now ?? DateTime.now();
    final month = d.month.toString().padLeft(2, '0');
    final day = d.day.toString().padLeft(2, '0');
    return '${d.year}-$month-$day';
  }

  static String buildDailyTip(DailyNutritionLog log) {
    if (log.meals.isEmpty) {
      return AppStrings.tipLogFirstMeal;
    }
    if (log.consumedCalories >= log.targets.dailyCalories) {
      return AppStrings.tipOverCalories;
    }
    final proteinRatio = log.targets.proteinG > 0
        ? log.consumedProteinG / log.targets.proteinG
        : 1.0;
    final carbsRatio = log.targets.carbsG > 0
        ? log.consumedCarbsG / log.targets.carbsG
        : 1.0;

    if (proteinRatio < 0.6) {
      return AppStrings.tipNeedProtein;
    }
    if (carbsRatio < 0.5) {
      return AppStrings.tipNeedCarbs;
    }
    return AppStrings.tipBalanced;
  }

  Future<void> startWatching({
    required String uid,
    String? email,
    String? displayName,
  }) async {
    if (_activeUid == uid && state is NutritionLoaded) return;
    _activeUid = uid;
    emit(const NutritionLoading());

    await _repository.ensureUserProfile(
      uid: uid,
      email: email,
      displayName: displayName,
    );

    final dateKey = todayDateKey();

    await _profileSub?.cancel();
    await _dailySub?.cancel();

    _profileSub = _repository.watchUserProfile(uid).listen(
      (profile) {
        _latestProfile = profile;
        _emitIfReady();
      },
      onError: (Object e) => emit(NutritionError(e.toString())),
    );

    _dailySub = _repository.watchDailyLog(uid, dateKey).listen(
      (daily) {
        _latestDailyLog = daily;
        _emitIfReady();
      },
      onError: (Object e) => emit(NutritionError(e.toString())),
    );
  }

  void _emitIfReady() {
    final profile = _latestProfile;
    final daily = _latestDailyLog;
    if (profile != null && daily != null) {
      emit(NutritionLoaded(
        profile: profile,
        dailyLog: daily,
        dailyTip: buildDailyTip(daily),
      ));
    }
  }

  Future<bool> logMeal(MealLog meal) async {
    final uid = _activeUid;
    if (uid == null) return false;

    final result = await _logMealUseCase(
      LogMealParams(
        uid: uid,
        dateKey: todayDateKey(),
        meal: meal,
      ),
    );
    return result.isRight();
  }

  Future<bool> deleteMeal(MealLog meal) async {
    final uid = _activeUid;
    if (uid == null) return false;

    final result = await _deleteMealUseCase(
      DeleteMealParams(
        uid: uid,
        dateKey: todayDateKey(),
        meal: meal,
      ),
    );
    return result.isRight();
  }

  Future<bool> updateTargets(NutritionTargets targets) async {
    final uid = _activeUid;
    if (uid == null) return false;

    final result = await _updateTargetsUseCase(
      UpdateTargetsParams(
        uid: uid,
        dateKey: todayDateKey(),
        targets: targets,
      ),
    );
    return result.isRight();
  }

  Future<bool> updateProfileDetails({
    String? displayName,
    String? photoUrl,
    UserMeasurements? measurements,
    UserPreferences? preferences,
  }) async {
    final uid = _activeUid;
    if (uid == null) return false;

    final result = await _repository.updateProfileDetails(
      uid: uid,
      displayName: displayName,
      photoUrl: photoUrl,
      measurements: measurements,
      preferences: preferences,
    );
    return result.isRight();
  }

  void clear() {
    _activeUid = null;
    _latestProfile = null;
    _latestDailyLog = null;
    _profileSub?.cancel();
    _dailySub?.cancel();
    emit(const NutritionInitial());
  }

  @override
  Future<void> close() {
    _profileSub?.cancel();
    _dailySub?.cancel();
    return super.close();
  }
}
