import 'package:flutter_test/flutter_test.dart';
import 'package:nutri_mind_ai/models/chat_message.dart';

void main() {
  group('ScannedMealEstimate.tryParse', () {
    test('parses valid JSON response from Gemini', () {
      const rawJson = '''
      {
        "name": "Grilled Chicken Salad",
        "calories": 420,
        "proteinG": 38,
        "carbsG": 18,
        "fatG": 20,
        "summary": "A balanced high-protein salad."
      }
      ''';

      final result = ScannedMealEstimate.tryParse(rawJson);
      expect(result, isNotNull);
      expect(result!.name, 'Grilled Chicken Salad');
      expect(result.calories, 420);
      expect(result.proteinG, 38);
      expect(result.carbsG, 18);
      expect(result.fatG, 20);
      expect(result.summary, 'A balanced high-protein salad.');
    });

    test('strips markdown code fences if present', () {
      const fenced = '''```json
      {"name":"Oatmeal","calories":310,"proteinG":12,"carbsG":52,"fatG":6,"summary":"Warm oats"}
      ```''';

      final result = ScannedMealEstimate.tryParse(fenced);
      expect(result, isNotNull);
      expect(result!.name, 'Oatmeal');
      expect(result.calories, 310);
    });

    test('returns null on invalid JSON', () {
      expect(ScannedMealEstimate.tryParse('not json'), isNull);
    });
  });
}
