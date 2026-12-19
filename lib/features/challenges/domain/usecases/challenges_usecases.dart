import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:nutri_mind_ai/core/error/failures.dart';
import 'package:nutri_mind_ai/core/usecases/usecase.dart';
import 'package:nutri_mind_ai/features/challenges/domain/entities/challenge_entity.dart';
import 'package:nutri_mind_ai/features/challenges/domain/repositories/challenges_repository.dart';

class ChallengeActionParams extends Equatable {
  final String uid;
  final String challengeId;

  const ChallengeActionParams({
    required this.uid,
    required this.challengeId,
  });

  @override
  List<Object?> get props => [uid, challengeId];
}

class JoinChallengeUseCase implements UseCase<void, ChallengeActionParams> {
  final ChallengesRepository _repository;

  JoinChallengeUseCase(this._repository);

  @override
  Future<Either<Failure, void>> call(ChallengeActionParams params) {
    return _repository.joinChallenge(
      uid: params.uid,
      challengeId: params.challengeId,
    );
  }
}

class LeaveChallengeUseCase implements UseCase<void, ChallengeActionParams> {
  final ChallengesRepository _repository;

  LeaveChallengeUseCase(this._repository);

  @override
  Future<Either<Failure, void>> call(ChallengeActionParams params) {
    return _repository.leaveChallenge(
      uid: params.uid,
      challengeId: params.challengeId,
    );
  }
}

class LogChallengeProgressParams extends Equatable {
  final String uid;
  final ChallengeEntity challenge;
  final int delta;

  const LogChallengeProgressParams({
    required this.uid,
    required this.challenge,
    this.delta = 1,
  });

  @override
  List<Object?> get props => [uid, challenge, delta];
}

class LogChallengeProgressUseCase
    implements UseCase<void, LogChallengeProgressParams> {
  final ChallengesRepository _repository;

  LogChallengeProgressUseCase(this._repository);

  @override
  Future<Either<Failure, void>> call(LogChallengeProgressParams params) {
    return _repository.logChallengeProgress(
      uid: params.uid,
      challenge: params.challenge,
      delta: params.delta,
    );
  }
}
