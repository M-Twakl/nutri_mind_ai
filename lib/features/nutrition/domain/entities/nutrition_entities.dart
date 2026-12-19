import 'package:equatable/equatable.dart';

class NutritionTargets extends Equatable {
  final int dailyCalories;
  final int proteinG;
  final int carbsG;
  final int fatG;

  const NutritionTargets({
    this.dailyCalories = 2200,
    this.proteinG = 150,
    this.carbsG = 220,
    this.fatG = 70,
  });

  Map<String, dynamic> toMap() => {
        'dailyCalories': dailyCalories,
        'proteinG': proteinG,
        'carbsG': carbsG,
        'fatG': fatG,
      };

  factory NutritionTargets.fromMap(Map<String, dynamic>? map) {
    if (map == null) return const NutritionTargets();
    return NutritionTargets(
      dailyCalories: (map['dailyCalories'] as num?)?.toInt() ?? 2200,
      proteinG: (map['proteinG'] as num?)?.toInt() ?? 150,
      carbsG: (map['carbsG'] as num?)?.toInt() ?? 220,
      fatG: (map['fatG'] as num?)?.toInt() ?? 70,
    );
  }

  @override
  List<Object?> get props => [dailyCalories, proteinG, carbsG, fatG];
}

class MealLog extends Equatable {
  final String id;
  final String name;
  final int calories;
  final int proteinG;
  final int carbsG;
  final int fatG;
  final String source; // 'ai_scan' | 'manual'
  final DateTime createdAt;

  const MealLog({
    required this.id,
    required this.name,
    required this.calories,
    required this.proteinG,
    required this.carbsG,
    required this.fatG,
    this.source = 'ai_scan',
    required this.createdAt,
  });

  MealLog copyWith({
    String? id,
    String? name,
    int? calories,
    int? proteinG,
    int? carbsG,
    int? fatG,
    String? source,
    DateTime? createdAt,
  }) {
    return MealLog(
      id: id ?? this.id,
      name: name ?? this.name,
      calories: calories ?? this.calories,
      proteinG: proteinG ?? this.proteinG,
      carbsG: carbsG ?? this.carbsG,
      fatG: fatG ?? this.fatG,
      source: source ?? this.source,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  List<Object?> get props =>
      [id, name, calories, proteinG, carbsG, fatG, source, createdAt];
}

class DailyNutritionLog extends Equatable {
  final String dateKey;
  final NutritionTargets targets;
  final int consumedCalories;
  final int consumedProteinG;
  final int consumedCarbsG;
  final int consumedFatG;
  final List<MealLog> meals;

  const DailyNutritionLog({
    required this.dateKey,
    this.targets = const NutritionTargets(),
    this.consumedCalories = 0,
    this.consumedProteinG = 0,
    this.consumedCarbsG = 0,
    this.consumedFatG = 0,
    this.meals = const [],
  });

  @override
  List<Object?> get props => [
        dateKey,
        targets,
        consumedCalories,
        consumedProteinG,
        consumedCarbsG,
        consumedFatG,
        meals,
      ];
}

class UserMeasurements extends Equatable {
  final double weightKg;
  final double heightCm;
  final int age;
  final String activityLevel; // 'Sedentary' | 'Moderate' | 'Active'

  const UserMeasurements({
    this.weightKg = 70.0,
    this.heightCm = 175.0,
    this.age = 25,
    this.activityLevel = 'Moderate',
  });

  Map<String, dynamic> toMap() => {
        'weightKg': weightKg,
        'heightCm': heightCm,
        'age': age,
        'activityLevel': activityLevel,
      };

  factory UserMeasurements.fromMap(Map<String, dynamic>? map) {
    if (map == null) return const UserMeasurements();
    return UserMeasurements(
      weightKg: (map['weightKg'] as num?)?.toDouble() ?? 70.0,
      heightCm: (map['heightCm'] as num?)?.toDouble() ?? 175.0,
      age: (map['age'] as num?)?.toInt() ?? 25,
      activityLevel: map['activityLevel'] as String? ?? 'Moderate',
    );
  }

  @override
  List<Object?> get props => [weightKg, heightCm, age, activityLevel];
}

class UserPreferences extends Equatable {
  final String dietType; // 'Balanced' | 'High Protein' | 'Keto' | 'Vegan'
  final String allergies;

  const UserPreferences({
    this.dietType = 'Balanced',
    this.allergies = '',
  });

  Map<String, dynamic> toMap() => {
        'dietType': dietType,
        'allergies': allergies,
      };

  factory UserPreferences.fromMap(Map<String, dynamic>? map) {
    if (map == null) return const UserPreferences();
    return UserPreferences(
      dietType: map['dietType'] as String? ?? 'Balanced',
      allergies: map['allergies'] as String? ?? '',
    );
  }

  @override
  List<Object?> get props => [dietType, allergies];
}

class UserNutritionProfile extends Equatable {
  final String uid;
  final String displayName;
  final String email;
  final String? photoUrl;
  final NutritionTargets targets;
  final UserMeasurements measurements;
  final UserPreferences preferences;
  final List<String> loggedDates;
  final int xp;
  final int level;

  const UserNutritionProfile({
    required this.uid,
    this.displayName = '',
    this.email = '',
    this.photoUrl,
    this.targets = const NutritionTargets(),
    this.measurements = const UserMeasurements(),
    this.preferences = const UserPreferences(),
    this.loggedDates = const [],
    this.xp = 0,
    this.level = 1,
  });

  int get xpInCurrentLevel => xp % 500;
  int get xpForNextLevel => 500;

  @override
  List<Object?> get props => [
        uid,
        displayName,
        email,
        photoUrl,
        targets,
        measurements,
        preferences,
        loggedDates,
        xp,
        level,
      ];
}
