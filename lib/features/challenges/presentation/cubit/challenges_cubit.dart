import 'dart:async';
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nutri_mind_ai/core/error/failures.dart';
import 'package:nutri_mind_ai/features/challenges/domain/entities/challenge_entity.dart';
import 'package:nutri_mind_ai/features/challenges/domain/repositories/challenges_repository.dart';
import 'package:nutri_mind_ai/features/challenges/domain/usecases/challenges_usecases.dart';

part 'challenges_state.dart';

class ChallengesCubit extends Cubit<ChallengesState> {
  final ChallengesRepository _repository;
  final JoinChallengeUseCase _joinUseCase;
  final LeaveChallengeUseCase _leaveUseCase;
  final LogChallengeProgressUseCase _logProgressUseCase;

  StreamSubscription<List<ChallengeEntity>>? _subscription;
  String? _activeUid;

  ChallengesCubit({
    required ChallengesRepository repository,
    required JoinChallengeUseCase joinUseCase,
    required LeaveChallengeUseCase leaveUseCase,
    required LogChallengeProgressUseCase logProgressUseCase,
  })  : _repository = repository,
        _joinUseCase = joinUseCase,
        _leaveUseCase = leaveUseCase,
        _logProgressUseCase = logProgressUseCase,
        super(const ChallengesInitial());

  Future<void> startWatching(String uid) async {
    if (_activeUid == uid && state is ChallengesLoaded) return;
    _activeUid = uid;
    emit(const ChallengesLoading());

    await _subscription?.cancel();
    _subscription = _repository.watchChallenges(uid).listen(
      (challenges) => emit(ChallengesLoaded(challenges)),
      onError: (Object e) => emit(ChallengesError(e.toString())),
    );

    // Seed starter challenges without blocking the live stream.
    unawaited(
      _repository
          .ensureSeedChallenges()
          .timeout(
            const Duration(seconds: 8),
            onTimeout: () => const Left<Failure, void>(
              ServerFailure('Seed timeout'),
            ),
          ),
    );
  }

  Future<bool> joinChallenge(String challengeId) async {
    final uid = _activeUid;
    if (uid == null) return false;
    final res = await _joinUseCase(
      ChallengeActionParams(uid: uid, challengeId: challengeId),
    );
    return res.isRight();
  }

  Future<bool> leaveChallenge(String challengeId) async {
    final uid = _activeUid;
    if (uid == null) return false;
    final res = await _leaveUseCase(
      ChallengeActionParams(uid: uid, challengeId: challengeId),
    );
    return res.isRight();
  }

  Future<bool> logProgress(ChallengeEntity challenge, {int delta = 1}) async {
    final uid = _activeUid;
    if (uid == null) return false;
    final res = await _logProgressUseCase(
      LogChallengeProgressParams(
        uid: uid,
        challenge: challenge,
        delta: delta,
      ),
    );
    return res.isRight();
  }

  void clear() {
    _activeUid = null;
    _subscription?.cancel();
    emit(const ChallengesInitial());
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}
