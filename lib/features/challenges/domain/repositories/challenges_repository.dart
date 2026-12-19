import 'package:dartz/dartz.dart';
import 'package:nutri_mind_ai/core/error/failures.dart';
import 'package:nutri_mind_ai/features/challenges/domain/entities/challenge_entity.dart';

abstract class ChallengesRepository {
  Stream<List<ChallengeEntity>> watchChallenges(String uid);

  Future<Either<Failure, void>> ensureSeedChallenges();

  Future<Either<Failure, void>> joinChallenge({
    required String uid,
    required String challengeId,
  });

  Future<Either<Failure, void>> leaveChallenge({
    required String uid,
    required String challengeId,
  });

  Future<Either<Failure, void>> logChallengeProgress({
    required String uid,
    required ChallengeEntity challenge,
    int delta = 1,
  });
}
