import 'package:dartz/dartz.dart';
import 'package:nutri_mind_ai/core/error/failures.dart';
import 'package:nutri_mind_ai/features/challenges/data/datasources/challenges_remote_data_source.dart';
import 'package:nutri_mind_ai/features/challenges/domain/entities/challenge_entity.dart';
import 'package:nutri_mind_ai/features/challenges/domain/repositories/challenges_repository.dart';

class ChallengesRepositoryImpl implements ChallengesRepository {
  final ChallengesRemoteDataSource _remoteDataSource;

  ChallengesRepositoryImpl(this._remoteDataSource);

  @override
  Future<Either<Failure, void>> ensureSeedChallenges() async {
    try {
      await _remoteDataSource.ensureSeedChallenges();
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Stream<List<ChallengeEntity>> watchChallenges(String uid) {
    return _remoteDataSource.watchChallenges(uid);
  }

  @override
  Future<Either<Failure, void>> joinChallenge({
    required String uid,
    required String challengeId,
  }) async {
    try {
      await _remoteDataSource.joinChallenge(uid: uid, challengeId: challengeId);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> leaveChallenge({
    required String uid,
    required String challengeId,
  }) async {
    try {
      await _remoteDataSource.leaveChallenge(
        uid: uid,
        challengeId: challengeId,
      );
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> logChallengeProgress({
    required String uid,
    required ChallengeEntity challenge,
    int delta = 1,
  }) async {
    try {
      await _remoteDataSource.logChallengeProgress(
        uid: uid,
        challenge: challenge,
        delta: delta,
      );
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
