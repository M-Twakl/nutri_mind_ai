part of 'nutrition_cubit.dart';

sealed class NutritionState extends Equatable {
  const NutritionState();

  @override
  List<Object?> get props => [];
}

final class NutritionInitial extends NutritionState {
  const NutritionInitial();
}

final class NutritionLoading extends NutritionState {
  const NutritionLoading();
}

final class NutritionLoaded extends NutritionState {
  final UserNutritionProfile profile;
  final DailyNutritionLog dailyLog;
  final String dailyTip;

  const NutritionLoaded({
    required this.profile,
    required this.dailyLog,
    required this.dailyTip,
  });

  @override
  List<Object?> get props => [profile, dailyLog, dailyTip];
}

final class NutritionError extends NutritionState {
  final String message;

  const NutritionError(this.message);

  @override
  List<Object?> get props => [message];
}
