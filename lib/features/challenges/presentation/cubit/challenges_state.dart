part of 'challenges_cubit.dart';

sealed class ChallengesState extends Equatable {
  const ChallengesState();

  @override
  List<Object?> get props => [];
}

final class ChallengesInitial extends ChallengesState {
  const ChallengesInitial();
}

final class ChallengesLoading extends ChallengesState {
  const ChallengesLoading();
}

final class ChallengesLoaded extends ChallengesState {
  final List<ChallengeEntity> allChallenges;

  const ChallengesLoaded(this.allChallenges);

  List<ChallengeEntity> get myChallenges =>
      allChallenges.where((c) => c.isJoined).toList();

  List<ChallengeEntity> get communityChallenges => allChallenges;

  @override
  List<Object?> get props => [allChallenges];
}

final class ChallengesError extends ChallengesState {
  final String message;

  const ChallengesError(this.message);

  @override
  List<Object?> get props => [message];
}
