import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:nutri_mind_ai/features/challenges/domain/entities/challenge_entity.dart';

abstract class ChallengesRemoteDataSource {
  Stream<List<ChallengeEntity>> watchChallenges(String uid);

  Future<void> ensureSeedChallenges();

  Future<void> joinChallenge({
    required String uid,
    required String challengeId,
  });

  Future<void> leaveChallenge({
    required String uid,
    required String challengeId,
  });

  Future<void> logChallengeProgress({
    required String uid,
    required ChallengeEntity challenge,
    int delta = 1,
  });
}

class FirestoreChallengesRemoteDataSource implements ChallengesRemoteDataSource {
  final FirebaseFirestore _firestore;

  FirestoreChallengesRemoteDataSource({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> get _challengesCol =>
      _firestore.collection('challenges');

  DocumentReference<Map<String, dynamic>> _participantDoc(
          String challengeId, String uid) =>
      _challengesCol.doc(challengeId).collection('participants').doc(uid);

  @override
  Future<void> ensureSeedChallenges() async {
    final existing = await _challengesCol.limit(1).get();
    if (existing.docs.isNotEmpty) return;

    final seeds = [
      {
        'id': 'weekly_macro_master',
        'title': 'Weekly Macro Master',
        'subtitle': 'Hit your daily protein & fiber goal 7 times',
        'description':
            'Stay consistent with your daily protein and fiber targets to build lasting nutrition habits and earn bonus XP.',
        'category': 'macros',
        'targetValue': 7,
        'xpReward': 500,
        'participantCount': 24,
        'daysLeft': 5,
      },
      {
        'id': 'hydration_hero',
        'title': 'Hydration Hero',
        'subtitle': 'Drink 2L of water daily for 10 days',
        'description':
            'Proper hydration improves energy, digestion, and recovery. Log your daily hydration milestone!',
        'category': 'hydration',
        'targetValue': 10,
        'xpReward': 250,
        'participantCount': 128,
        'daysLeft': 10,
      },
      {
        'id': 'balanced_chef',
        'title': 'Balanced Chef',
        'subtitle': 'Log 5 home-cooked balanced meals',
        'description':
            'Prepare and scan or log 5 whole-food meals with balanced protein, carbs, and healthy fats.',
        'category': 'chef',
        'targetValue': 5,
        'xpReward': 300,
        'participantCount': 86,
        'daysLeft': 7,
      },
      {
        'id': 'workout_warrior',
        'title': 'Workout Warrior',
        'subtitle': 'Complete 4 active training sessions',
        'description':
            'Pair smart nutrition with regular movement by completing 4 active workout sessions this week.',
        'category': 'fitness',
        'targetValue': 4,
        'xpReward': 400,
        'participantCount': 312,
        'daysLeft': 6,
      },
    ];

    final batch = _firestore.batch();
    for (final seed in seeds) {
      final id = seed['id'] as String;
      batch.set(_challengesCol.doc(id), seed);
    }
    await batch.commit();
  }

  @override
  Stream<List<ChallengeEntity>> watchChallenges(String uid) {
    return _challengesCol.snapshots().asyncMap((challengesSnap) async {
      final results = <ChallengeEntity>[];

      for (final doc in challengesSnap.docs) {
        final d = doc.data();
        final partSnap = await _participantDoc(doc.id, uid).get();
        final partData = partSnap.data();

        results.add(
          ChallengeEntity(
            id: doc.id,
            title: d['title'] as String? ?? 'Challenge',
            subtitle: d['subtitle'] as String? ?? '',
            description: d['description'] as String? ?? '',
            category: d['category'] as String? ?? 'macros',
            targetValue: (d['targetValue'] as num?)?.toInt() ?? 1,
            currentProgress: (partData?['progress'] as num?)?.toInt() ?? 0,
            xpReward: (d['xpReward'] as num?)?.toInt() ?? 100,
            participantCount: (d['participantCount'] as num?)?.toInt() ?? 0,
            daysLeft: (d['daysLeft'] as num?)?.toInt() ?? 7,
            isJoined: partSnap.exists,
            isCompleted: partData?['completed'] as bool? ?? false,
          ),
        );
      }

      return results;
    });
  }

  @override
  Future<void> joinChallenge({
    required String uid,
    required String challengeId,
  }) async {
    final challengeRef = _challengesCol.doc(challengeId);
    final partRef = _participantDoc(challengeId, uid);

    await _firestore.runTransaction((tx) async {
      final partSnap = await tx.get(partRef);
      if (partSnap.exists) return;

      final challengeSnap = await tx.get(challengeRef);
      final currentCount =
          (challengeSnap.data()?['participantCount'] as num?)?.toInt() ?? 0;

      tx.set(partRef, {
        'uid': uid,
        'progress': 0,
        'completed': false,
        'joinedAt': FieldValue.serverTimestamp(),
      });
      tx.update(challengeRef, {
        'participantCount': currentCount + 1,
      });
    });
  }

  @override
  Future<void> leaveChallenge({
    required String uid,
    required String challengeId,
  }) async {
    final challengeRef = _challengesCol.doc(challengeId);
    final partRef = _participantDoc(challengeId, uid);

    await _firestore.runTransaction((tx) async {
      final partSnap = await tx.get(partRef);
      if (!partSnap.exists) return;

      final challengeSnap = await tx.get(challengeRef);
      final currentCount =
          (challengeSnap.data()?['participantCount'] as num?)?.toInt() ?? 0;

      tx.delete(partRef);
      tx.update(challengeRef, {
        'participantCount': (currentCount - 1).clamp(0, 999999),
      });
    });
  }

  @override
  Future<void> logChallengeProgress({
    required String uid,
    required ChallengeEntity challenge,
    int delta = 1,
  }) async {
    final partRef = _participantDoc(challenge.id, uid);
    final userRef = _firestore.collection('users').doc(uid);

    await _firestore.runTransaction((tx) async {
      final partSnap = await tx.get(partRef);
      if (!partSnap.exists) return;

      final wasCompleted = partSnap.data()?['completed'] as bool? ?? false;
      final currentProgress =
          (partSnap.data()?['progress'] as num?)?.toInt() ?? 0;
      final nextProgress =
          (currentProgress + delta).clamp(0, challenge.targetValue);
      final nowCompleted = nextProgress >= challenge.targetValue;

      tx.update(partRef, {
        'progress': nextProgress,
        'completed': nowCompleted,
        'updatedAt': FieldValue.serverTimestamp(),
      });

      if (!wasCompleted && nowCompleted) {
        final userSnap = await tx.get(userRef);
        final prevXp = (userSnap.data()?['xp'] as num?)?.toInt() ?? 0;
        final nextXp = prevXp + challenge.xpReward;
        tx.set(
          userRef,
          {
            'xp': nextXp,
            'level': (nextXp ~/ 500) + 1,
          },
          SetOptions(merge: true),
        );
      }
    });
  }
}
