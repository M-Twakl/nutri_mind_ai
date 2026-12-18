import 'dart:typed_data';
import 'package:equatable/equatable.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:nutri_mind_ai/core/localization/app_strings.dart';
import 'package:nutri_mind_ai/models/chat_message.dart';

part 'chat_state.dart';

class ChatCubit extends Cubit<ChatState> {
  static const String geminiModel = 'gemini-2.5-flash';
  static final _apiKey = dotenv.env['GEMINI_API_KEY'] ?? '';

  late final GenerativeModel _model;
  late final GenerativeModel _scannerModel;
  late final ChatSession _chatSession;

  final List<ChatMessage> _messages = [];

  ChatCubit() : super(ChatInitial()) {
    _initModel();
  }

  void _initModel() {
    _model = GenerativeModel(
      model: geminiModel,
      apiKey: _apiKey,
      systemInstruction: Content.system(
        'You are NutriMind, a helpful, encouraging, and expert AI nutrition assistant. '
        'Keep answers concise, use markdown formatting for readability, and focus on health and diet.',
      ),
    );

    _scannerModel = GenerativeModel(
      model: geminiModel,
      apiKey: _apiKey,
      generationConfig: GenerationConfig(
        responseMimeType: 'application/json',
        responseSchema: Schema.object(
          properties: {
            'name': Schema.string(description: 'Short meal title'),
            'calories': Schema.integer(description: 'Estimated total kcal'),
            'proteinG': Schema.integer(description: 'Estimated protein in grams'),
            'carbsG': Schema.integer(description: 'Estimated carbs in grams'),
            'fatG': Schema.integer(description: 'Estimated fat in grams'),
            'summary': Schema.string(
              description: 'Concise markdown nutritional breakdown',
            ),
          },
          requiredProperties: [
            'name',
            'calories',
            'proteinG',
            'carbsG',
            'fatG',
            'summary',
          ],
        ),
      ),
    );

    _chatSession = _model.startChat();
    _messages.addAll(state.messages);
  }

  Future<void> sendMessage(String text) async {
    if (text.trim().isEmpty) return;

    final userMessage = ChatMessage(text: text, isUser: true);
    _messages.add(userMessage);
    emit(ChatLoading(List.from(_messages)));

    try {
      final response = await _chatSession.sendMessage(Content.text(text));
      final responseText = response.text;

      if (responseText != null) {
        final aiMessage = ChatMessage(text: responseText, isUser: false);
        _messages.add(aiMessage);
        emit(ChatUpdated(List.from(_messages)));
      } else {
        emit(ChatError(List.from(_messages), 'Received an empty response.'));
      }
    } catch (e) {
      emit(ChatError(List.from(_messages), 'Failed to connect to NutriMind: $e'));
    }
  }

  Future<void> scanFood(Uint8List imageBytes) async {
    final userMessage = ChatMessage(
      text: AppStrings.scanMealPrompt,
      isUser: true,
      imageBytes: imageBytes,
    );
    _messages.add(userMessage);
    emit(ChatLoading(List.from(_messages)));

    try {
      const prompt =
          'Analyze the food in this image. Estimate total calories and macronutrients '
          '(proteinG, carbsG, fatG) as integers, provide a concise meal name, and a '
          'helpful markdown summary.';

      final content = Content.multi([
        TextPart(prompt),
        DataPart('image/jpeg', imageBytes),
      ]);

      final response = await _scannerModel.generateContent([content]);
      final responseText = response.text;

      if (responseText != null) {
        final estimate = ScannedMealEstimate.tryParse(responseText);
        final displayText =
            (estimate != null && estimate.summary.isNotEmpty)
                ? estimate.summary
                : responseText;

        final aiMessage = ChatMessage(
          text: displayText,
          isUser: false,
          mealEstimate: estimate,
        );
        _messages.add(aiMessage);
        emit(ChatUpdated(List.from(_messages)));
      } else {
        emit(ChatError(List.from(_messages), 'Received an empty response.'));
      }
    } catch (e) {
      emit(ChatError(List.from(_messages), 'Failed to analyze image: $e'));
    }
  }

  void markMealAsLogged(ChatMessage target) {
    final idx = _messages.indexOf(target);
    if (idx == -1) return;
    _messages[idx] = _messages[idx].copyWith(isMealLogged: true);
    emit(ChatUpdated(List.from(_messages)));
  }
}
