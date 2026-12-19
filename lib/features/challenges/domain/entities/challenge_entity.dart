import 'package:equatable/equatable.dart';

class ChallengeEntity extends Equatable {
  final String id;
  final String title;
  final String subtitle;
  final String description;
  final String category; // 'macros' | 'hydration' | 'chef' | 'fitness'
  final int targetValue;
  final int currentProgress;
  final int xpReward;
  final int participantCount;
  final int daysLeft;
  final bool isJoined;
  final bool isCompleted;

  const ChallengeEntity({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.description,
    required this.category,
    required this.targetValue,
    this.currentProgress = 0,
    required this.xpReward,
    this.participantCount = 0,
    this.daysLeft = 7,
    this.isJoined = false,
    this.isCompleted = false,
  });

  double get progressRatio =>
      targetValue <= 0 ? 0.0 : (currentProgress / targetValue).clamp(0.0, 1.0);

  int get progressPercent => (progressRatio * 100).round();

  ChallengeEntity copyWith({
    int? currentProgress,
    int? participantCount,
    bool? isJoined,
    bool? isCompleted,
  }) {
    return ChallengeEntity(
      id: id,
      title: title,
      subtitle: subtitle,
      description: description,
      category: category,
      targetValue: targetValue,
      currentProgress: currentProgress ?? this.currentProgress,
      xpReward: xpReward,
      participantCount: participantCount ?? this.participantCount,
      daysLeft: daysLeft,
      isJoined: isJoined ?? this.isJoined,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }

  @override
  List<Object?> get props => [
        id,
        title,
        subtitle,
        description,
        category,
        targetValue,
        currentProgress,
        xpReward,
        participantCount,
        daysLeft,
        isJoined,
        isCompleted,
      ];
}
