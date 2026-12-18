import 'dart:convert';
import 'dart:typed_data';

class ScannedMealEstimate {
  final String name;
  final int calories;
  final int proteinG;
  final int carbsG;
  final int fatG;
  final String summary;

  const ScannedMealEstimate({
    required this.name,
    required this.calories,
    required this.proteinG,
    required this.carbsG,
    required this.fatG,
    required this.summary,
  });

  factory ScannedMealEstimate.fromJson(Map<String, dynamic> json) {
    return ScannedMealEstimate(
      name: (json['name'] as String?)?.trim().isNotEmpty == true
          ? (json['name'] as String).trim()
          : 'Scanned Meal',
      calories: (json['calories'] as num?)?.round() ?? 0,
      proteinG: (json['proteinG'] as num?)?.round() ?? 0,
      carbsG: (json['carbsG'] as num?)?.round() ?? 0,
      fatG: (json['fatG'] as num?)?.round() ?? 0,
      summary: (json['summary'] as String?)?.trim() ?? '',
    );
  }

  static ScannedMealEstimate? tryParse(String raw) {
    try {
      final cleaned = raw
          .replaceAll(RegExp(r'^```json\s*'), '')
          .replaceAll(RegExp(r'```\s*$'), '')
          .trim();
      final decoded = jsonDecode(cleaned);
      if (decoded is Map<String, dynamic>) {
        return ScannedMealEstimate.fromJson(decoded);
      }
      return null;
    } catch (_) {
      return null;
    }
  }
}

class ChatMessage {
  final String text;
  final bool isUser;
  final DateTime timestamp;
  final Uint8List? imageBytes;
  final ScannedMealEstimate? mealEstimate;
  final bool isMealLogged;

  ChatMessage({
    required this.text,
    required this.isUser,
    this.imageBytes,
    this.mealEstimate,
    this.isMealLogged = false,
    DateTime? timestamp,
  }) : timestamp = timestamp ?? DateTime.now();

  ChatMessage copyWith({
    String? text,
    bool? isUser,
    Uint8List? imageBytes,
    ScannedMealEstimate? mealEstimate,
    bool? isMealLogged,
    DateTime? timestamp,
  }) {
    return ChatMessage(
      text: text ?? this.text,
      isUser: isUser ?? this.isUser,
      imageBytes: imageBytes ?? this.imageBytes,
      mealEstimate: mealEstimate ?? this.mealEstimate,
      isMealLogged: isMealLogged ?? this.isMealLogged,
      timestamp: timestamp ?? this.timestamp,
    );
  }
}
