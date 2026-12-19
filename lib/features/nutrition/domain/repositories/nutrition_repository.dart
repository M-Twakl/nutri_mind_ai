import 'package:dartz/dartz.dart';
import 'package:nutri_mind_ai/core/error/failures.dart';
import 'package:nutri_mind_ai/features/nutrition/domain/entities/nutrition_entities.dart';

abstract class NutritionRepository {
  Stream<UserNutritionProfile> watchUserProfile(String uid);

  Stream<DailyNutritionLog> watchDailyLog(String uid, String dateKey);

  Future<Either<Failure, void>> ensureUserProfile({
    required String uid,
    String? email,
    String? displayName,
  });

  Future<Either<Failure, void>> logMeal({
    required String uid,
    required String dateKey,
    required MealLog meal,
  });

  Future<Either<Failure, void>> deleteMeal({
    required String uid,
    required String dateKey,
    required MealLog meal,
  });

  Future<Either<Failure, void>> updateTargets({
    required String uid,
    required String dateKey,
    required NutritionTargets targets,
  });

  Future<Either<Failure, void>> updateProfileDetails({
    required String uid,
    String? displayName,
    String? photoUrl,
    UserMeasurements? measurements,
    UserPreferences? preferences,
  });
}
