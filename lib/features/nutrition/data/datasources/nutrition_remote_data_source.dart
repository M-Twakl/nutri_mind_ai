import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:nutri_mind_ai/features/nutrition/domain/entities/nutrition_entities.dart';

abstract class NutritionRemoteDataSource {
  Stream<UserNutritionProfile> watchUserProfile(String uid);

  Stream<DailyNutritionLog> watchDailyLog(String uid, String dateKey);

  Future<void> ensureUserProfile({
    required String uid,
    String? email,
    String? displayName,
  });

  Future<void> logMeal({
    required String uid,
    required String dateKey,
    required MealLog meal,
  });

  Future<void> deleteMeal({
    required String uid,
    required String dateKey,
    required MealLog meal,
  });

  Future<void> updateTargets({
    required String uid,
    required String dateKey,
    required NutritionTargets targets,
  });

  Future<void> updateProfileDetails({
    required String uid,
    String? displayName,
    String? photoUrl,
    UserMeasurements? measurements,
    UserPreferences? preferences,
  });
}

class FirestoreNutritionRemoteDataSource implements NutritionRemoteDataSource {
  final FirebaseFirestore _firestore;

  FirestoreNutritionRemoteDataSource({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  DocumentReference<Map<String, dynamic>> _userDoc(String uid) =>
      _firestore.collection('users').doc(uid);

  DocumentReference<Map<String, dynamic>> _dailyLogDoc(
          String uid, String dateKey) =>
      _userDoc(uid).collection('dailyLogs').doc(dateKey);

  CollectionReference<Map<String, dynamic>> _mealsCol(
          String uid, String dateKey) =>
      _dailyLogDoc(uid, dateKey).collection('meals');

  @override
  Future<void> ensureUserProfile({
    required String uid,
    String? email,
    String? displayName,
  }) async {
    final docRef = _userDoc(uid);
    final snapshot = await docRef.get();
    if (!snapshot.exists) {
      await docRef.set({
        'displayName': displayName ?? '',
        'email': email ?? '',
        'targets': const NutritionTargets().toMap(),
        'xp': 0,
        'level': 1,
        'createdAt': FieldValue.serverTimestamp(),
      });
    } else if (displayName != null &&
        displayName.isNotEmpty &&
        (snapshot.data()?['displayName'] as String? ?? '').isEmpty) {
      await docRef.update({'displayName': displayName});
    }
  }

  @override
  Stream<UserNutritionProfile> watchUserProfile(String uid) {
    return _userDoc(uid).snapshots().map((snap) {
      final data = snap.data();
      if (data == null) {
        return UserNutritionProfile(uid: uid);
      }
      final xp = (data['xp'] as num?)?.toInt() ?? 0;
      return UserNutritionProfile(
        uid: uid,
        displayName: data['displayName'] as String? ?? '',
        email: data['email'] as String? ?? '',
        photoUrl: data['photoUrl'] as String?,
        targets: NutritionTargets.fromMap(
          data['targets'] as Map<String, dynamic>?,
        ),
        measurements: UserMeasurements.fromMap(
          data['measurements'] as Map<String, dynamic>?,
        ),
        preferences: UserPreferences.fromMap(
          data['preferences'] as Map<String, dynamic>?,
        ),
        loggedDates: (data['loggedDates'] as List<dynamic>?)
                ?.map((e) => e.toString())
                .toList() ??
            const [],
        xp: xp,
        level: (xp ~/ 500) + 1,
      );
    });
  }

  @override
  Stream<DailyNutritionLog> watchDailyLog(String uid, String dateKey) {
    return _mealsCol(uid, dateKey)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .asyncMap((mealsSnap) async {
      final dailySnap = await _dailyLogDoc(uid, dateKey).get();
      final dailyData = dailySnap.data();

      NutritionTargets targets;
      if (dailyData != null && dailyData['targets'] != null) {
        targets = NutritionTargets.fromMap(
          dailyData['targets'] as Map<String, dynamic>?,
        );
      } else {
        final userSnap = await _userDoc(uid).get();
        targets = NutritionTargets.fromMap(
          userSnap.data()?['targets'] as Map<String, dynamic>?,
        );
      }

      final meals = mealsSnap.docs.map((doc) {
        final d = doc.data();
        final ts = d['createdAt'];
        return MealLog(
          id: doc.id,
          name: d['name'] as String? ?? 'Meal',
          calories: (d['calories'] as num?)?.toInt() ?? 0,
          proteinG: (d['proteinG'] as num?)?.toInt() ?? 0,
          carbsG: (d['carbsG'] as num?)?.toInt() ?? 0,
          fatG: (d['fatG'] as num?)?.toInt() ?? 0,
          source: d['source'] as String? ?? 'manual',
          createdAt: ts is Timestamp ? ts.toDate() : DateTime.now(),
        );
      }).toList();

      final totals = dailyData?['totals'] as Map<String, dynamic>?;
      final consumedCalories = (totals?['calories'] as num?)?.toInt() ??
          meals.fold<int>(0, (sum, m) => sum + m.calories);
      final consumedProteinG = (totals?['proteinG'] as num?)?.toInt() ??
          meals.fold<int>(0, (sum, m) => sum + m.proteinG);
      final consumedCarbsG = (totals?['carbsG'] as num?)?.toInt() ??
          meals.fold<int>(0, (sum, m) => sum + m.carbsG);
      final consumedFatG = (totals?['fatG'] as num?)?.toInt() ??
          meals.fold<int>(0, (sum, m) => sum + m.fatG);

      return DailyNutritionLog(
        dateKey: dateKey,
        targets: targets,
        consumedCalories: consumedCalories,
        consumedProteinG: consumedProteinG,
        consumedCarbsG: consumedCarbsG,
        consumedFatG: consumedFatG,
        meals: meals,
      );
    });
  }

  @override
  Future<void> logMeal({
    required String uid,
    required String dateKey,
    required MealLog meal,
  }) async {
    final userRef = _userDoc(uid);
    final logRef = _dailyLogDoc(uid, dateKey);
    final mealRef = meal.id.isEmpty
        ? _mealsCol(uid, dateKey).doc()
        : _mealsCol(uid, dateKey).doc(meal.id);

    await _firestore.runTransaction((tx) async {
      final userSnap = await tx.get(userRef);
      final logSnap = await tx.get(logRef);

      final defaultTargets = NutritionTargets.fromMap(
        userSnap.data()?['targets'] as Map<String, dynamic>?,
      );

      final existingTotals =
          logSnap.data()?['totals'] as Map<String, dynamic>? ?? {};
      final prevCalories = (existingTotals['calories'] as num?)?.toInt() ?? 0;
      final prevProtein = (existingTotals['proteinG'] as num?)?.toInt() ?? 0;
      final prevCarbs = (existingTotals['carbsG'] as num?)?.toInt() ?? 0;
      final prevFat = (existingTotals['fatG'] as num?)?.toInt() ?? 0;
      final prevCount = (existingTotals['mealCount'] as num?)?.toInt() ?? 0;

      tx.set(mealRef, {
        'name': meal.name,
        'calories': meal.calories,
        'proteinG': meal.proteinG,
        'carbsG': meal.carbsG,
        'fatG': meal.fatG,
        'source': meal.source,
        'createdAt': Timestamp.fromDate(meal.createdAt),
      });

      tx.set(
        logRef,
        {
          'targets': logSnap.data()?['targets'] ?? defaultTargets.toMap(),
          'totals': {
            'calories': prevCalories + meal.calories,
            'proteinG': prevProtein + meal.proteinG,
            'carbsG': prevCarbs + meal.carbsG,
            'fatG': prevFat + meal.fatG,
            'mealCount': prevCount + 1,
          },
          'updatedAt': FieldValue.serverTimestamp(),
        },
        SetOptions(merge: true),
      );

      final prevXp = (userSnap.data()?['xp'] as num?)?.toInt() ?? 0;
      tx.set(
        userRef,
        {
          'xp': prevXp + 25,
          'level': ((prevXp + 25) ~/ 500) + 1,
          'loggedDates': FieldValue.arrayUnion([dateKey]),
        },
        SetOptions(merge: true),
      );
    });
  }

  @override
  Future<void> deleteMeal({
    required String uid,
    required String dateKey,
    required MealLog meal,
  }) async {
    final logRef = _dailyLogDoc(uid, dateKey);
    final mealRef = _mealsCol(uid, dateKey).doc(meal.id);

    await _firestore.runTransaction((tx) async {
      final logSnap = await tx.get(logRef);
      final mealSnap = await tx.get(mealRef);
      if (!mealSnap.exists) return;

      final existingTotals =
          logSnap.data()?['totals'] as Map<String, dynamic>? ?? {};
      final prevCalories = (existingTotals['calories'] as num?)?.toInt() ?? 0;
      final prevProtein = (existingTotals['proteinG'] as num?)?.toInt() ?? 0;
      final prevCarbs = (existingTotals['carbsG'] as num?)?.toInt() ?? 0;
      final prevFat = (existingTotals['fatG'] as num?)?.toInt() ?? 0;
      final prevCount = (existingTotals['mealCount'] as num?)?.toInt() ?? 0;

      tx.delete(mealRef);
      tx.set(
        logRef,
        {
          'totals': {
            'calories': (prevCalories - meal.calories).clamp(0, 999999),
            'proteinG': (prevProtein - meal.proteinG).clamp(0, 999999),
            'carbsG': (prevCarbs - meal.carbsG).clamp(0, 999999),
            'fatG': (prevFat - meal.fatG).clamp(0, 999999),
            'mealCount': (prevCount - 1).clamp(0, 999999),
          },
          'updatedAt': FieldValue.serverTimestamp(),
        },
        SetOptions(merge: true),
      );
    });
  }

  @override
  Future<void> updateTargets({
    required String uid,
    required String dateKey,
    required NutritionTargets targets,
  }) async {
    final batch = _firestore.batch();
    batch.set(
      _userDoc(uid),
      {'targets': targets.toMap()},
      SetOptions(merge: true),
    );
    batch.set(
      _dailyLogDoc(uid, dateKey),
      {'targets': targets.toMap()},
      SetOptions(merge: true),
    );
    await batch.commit();
  }

  @override
  Future<void> updateProfileDetails({
    required String uid,
    String? displayName,
    String? photoUrl,
    UserMeasurements? measurements,
    UserPreferences? preferences,
  }) async {
    final payload = <String, dynamic>{};
    if (displayName != null) payload['displayName'] = displayName.trim();
    if (photoUrl != null) payload['photoUrl'] = photoUrl;
    if (measurements != null) payload['measurements'] = measurements.toMap();
    if (preferences != null) payload['preferences'] = preferences.toMap();
    if (payload.isEmpty) return;

    await _userDoc(uid).set(payload, SetOptions(merge: true));
  }
}
