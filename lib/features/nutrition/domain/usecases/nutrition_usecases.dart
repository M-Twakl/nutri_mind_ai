import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:nutri_mind_ai/core/error/failures.dart';
import 'package:nutri_mind_ai/core/usecases/usecase.dart';
import 'package:nutri_mind_ai/features/nutrition/domain/entities/nutrition_entities.dart';
import 'package:nutri_mind_ai/features/nutrition/domain/repositories/nutrition_repository.dart';

class LogMealParams extends Equatable {
  final String uid;
  final String dateKey;
  final MealLog meal;

  const LogMealParams({
    required this.uid,
    required this.dateKey,
    required this.meal,
  });

  @override
  List<Object?> get props => [uid, dateKey, meal];
}

class LogMealUseCase implements UseCase<void, LogMealParams> {
  final NutritionRepository _repository;

  LogMealUseCase(this._repository);

  @override
  Future<Either<Failure, void>> call(LogMealParams params) {
    return _repository.logMeal(
      uid: params.uid,
      dateKey: params.dateKey,
      meal: params.meal,
    );
  }
}

class DeleteMealParams extends Equatable {
  final String uid;
  final String dateKey;
  final MealLog meal;

  const DeleteMealParams({
    required this.uid,
    required this.dateKey,
    required this.meal,
  });

  @override
  List<Object?> get props => [uid, dateKey, meal];
}

class DeleteMealUseCase implements UseCase<void, DeleteMealParams> {
  final NutritionRepository _repository;

  DeleteMealUseCase(this._repository);

  @override
  Future<Either<Failure, void>> call(DeleteMealParams params) {
    return _repository.deleteMeal(
      uid: params.uid,
      dateKey: params.dateKey,
      meal: params.meal,
    );
  }
}

class UpdateTargetsParams extends Equatable {
  final String uid;
  final String dateKey;
  final NutritionTargets targets;

  const UpdateTargetsParams({
    required this.uid,
    required this.dateKey,
    required this.targets,
  });

  @override
  List<Object?> get props => [uid, dateKey, targets];
}

class UpdateTargetsUseCase implements UseCase<void, UpdateTargetsParams> {
  final NutritionRepository _repository;

  UpdateTargetsUseCase(this._repository);

  @override
  Future<Either<Failure, void>> call(UpdateTargetsParams params) {
    return _repository.updateTargets(
      uid: params.uid,
      dateKey: params.dateKey,
      targets: params.targets,
    );
  }
}
