import 'package:dartz/dartz.dart';
import 'package:nutri_mind_ai/core/error/failures.dart';
import 'package:nutri_mind_ai/features/nutrition/data/datasources/nutrition_remote_data_source.dart';
import 'package:nutri_mind_ai/features/nutrition/domain/entities/nutrition_entities.dart';
import 'package:nutri_mind_ai/features/nutrition/domain/repositories/nutrition_repository.dart';

class NutritionRepositoryImpl implements NutritionRepository {
  final NutritionRemoteDataSource _remoteDataSource;

  NutritionRepositoryImpl(this._remoteDataSource);

  @override
  Stream<UserNutritionProfile> watchUserProfile(String uid) {
    return _remoteDataSource.watchUserProfile(uid);
  }

  @override
  Stream<DailyNutritionLog> watchDailyLog(String uid, String dateKey) {
    return _remoteDataSource.watchDailyLog(uid, dateKey);
  }

  @override
  Future<Either<Failure, void>> ensureUserProfile({
    required String uid,
    String? email,
    String? displayName,
  }) async {
    try {
      await _remoteDataSource.ensureUserProfile(
        uid: uid,
        email: email,
        displayName: displayName,
      );
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> logMeal({
    required String uid,
    required String dateKey,
    required MealLog meal,
  }) async {
    try {
      await _remoteDataSource.logMeal(
        uid: uid,
        dateKey: dateKey,
        meal: meal,
      );
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteMeal({
    required String uid,
    required String dateKey,
    required MealLog meal,
  }) async {
    try {
      await _remoteDataSource.deleteMeal(
        uid: uid,
        dateKey: dateKey,
        meal: meal,
      );
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> updateTargets({
    required String uid,
    required String dateKey,
    required NutritionTargets targets,
  }) async {
    try {
      await _remoteDataSource.updateTargets(
        uid: uid,
        dateKey: dateKey,
        targets: targets,
      );
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> updateProfileDetails({
    required String uid,
    String? displayName,
    String? photoUrl,
    UserMeasurements? measurements,
    UserPreferences? preferences,
  }) async {
    try {
      await _remoteDataSource.updateProfileDetails(
        uid: uid,
        displayName: displayName,
        photoUrl: photoUrl,
        measurements: measurements,
        preferences: preferences,
      );
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
