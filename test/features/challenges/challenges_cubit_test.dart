import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nutri_mind_ai/core/error/failures.dart';
import 'package:nutri_mind_ai/features/challenges/domain/entities/challenge_entity.dart';
import 'package:nutri_mind_ai/features/challenges/domain/repositories/challenges_repository.dart';
import 'package:nutri_mind_ai/features/challenges/domain/usecases/challenges_usecases.dart';
import 'package:nutri_mind_ai/features/challenges/presentation/cubit/challenges_cubit.dart';

class FakeChallengesRepository implements ChallengesRepository {
  final _ctrl = StreamController<List<ChallengeEntity>>.broadcast();
  final List<String> joinedIds = [];
  final List<String> leftIds = [];
  final List<String> progressedIds = [];

  void emitChallenges(List<ChallengeEntity> list) => _ctrl.add(list);

  @override
  Future<Either<Failure, void>> ensureSeedChallenges() async =>
      const Right(null);

  @override
  Stream<List<ChallengeEntity>> watchChallenges(String uid) => _ctrl.stream;

  @override
  Future<Either<Failure, void>> joinChallenge({
    required String uid,
    required String challengeId,
  }) async {
    joinedIds.add(challengeId);
    return const Right(null);
  }

  @override
  Future<Either<Failure, void>> leaveChallenge({
    required String uid,
    required String challengeId,
  }) async {
    leftIds.add(challengeId);
    return const Right(null);
  }

  @override
  Future<Either<Failure, void>> logChallengeProgress({
    required String uid,
    required ChallengeEntity challenge,
    int delta = 1,
  }) async {
    progressedIds.add(challenge.id);
    return const Right(null);
  }

  Future<void> dispose() => _ctrl.close();
}

void main() {
  late FakeChallengesRepository fakeRepo;
  late ChallengesCubit cubit;

  setUp(() {
    fakeRepo = FakeChallengesRepository();
    cubit = ChallengesCubit(
      repository: fakeRepo,
      joinUseCase: JoinChallengeUseCase(fakeRepo),
      leaveUseCase: LeaveChallengeUseCase(fakeRepo),
      logProgressUseCase: LogChallengeProgressUseCase(fakeRepo),
    );
  });

  tearDown(() async {
    await cubit.close();
    await fakeRepo.dispose();
  });

  group('ChallengesCubit', () {
    test('separates joined myChallenges from communityChallenges', () async {
      await cubit.startWatching('u1');

      const c1 = ChallengeEntity(
        id: 'c1',
        title: 'Hydration Hero',
        subtitle: '2L daily',
        description: 'Drink water',
        category: 'hydration',
        targetValue: 10,
        xpReward: 250,
        isJoined: true,
      );
      const c2 = ChallengeEntity(
        id: 'c2',
        title: 'Workout Warrior',
        subtitle: '4 sessions',
        description: 'Move daily',
        category: 'fitness',
        targetValue: 4,
        xpReward: 400,
        isJoined: false,
      );

      fakeRepo.emitChallenges([c1, c2]);
      await Future<void>.delayed(Duration.zero);

      expect(cubit.state, isA<ChallengesLoaded>());
      final loaded = cubit.state as ChallengesLoaded;
      expect(loaded.myChallenges, [c1]);
      expect(loaded.communityChallenges, [c1, c2]);
    });

    test('join, logProgress, and leave delegate to use cases', () async {
      await cubit.startWatching('u1');

      const c1 = ChallengeEntity(
        id: 'c1',
        title: 'Hydration Hero',
        subtitle: '2L daily',
        description: 'Drink water',
        category: 'hydration',
        targetValue: 10,
        xpReward: 250,
        isJoined: true,
      );

      expect(await cubit.joinChallenge('c1'), isTrue);
      expect(fakeRepo.joinedIds, ['c1']);

      expect(await cubit.logProgress(c1), isTrue);
      expect(fakeRepo.progressedIds, ['c1']);

      expect(await cubit.leaveChallenge('c1'), isTrue);
      expect(fakeRepo.leftIds, ['c1']);
    });
  });
}
