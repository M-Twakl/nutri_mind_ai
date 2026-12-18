import 'dart:typed_data';
import 'package:equatable/equatable.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:nutri_mind_ai/models/chat_message.dart';

part 'chat_state.dart';

class ChatCubit extends Cubit<ChatState> {
  static final _apiKey = dotenv.env['GEMINI_API_KEY'] ?? '';

  late final GenerativeModel _model;
  late final ChatSession _chatSession;

  final List<ChatMessage> _messages = [];

  ChatCubit() : super(ChatInitial()) {
    _initModel();
  }

  void _initModel() {

    _model = GenerativeModel(
      model: 'gemini-3.6-flash',
      apiKey: _apiKey,

      systemInstruction: Content.system(
        'You are NutriMind, a helpful, encouraging, and expert AI nutrition assistant. '
        'Keep answers concise, use markdown formatting for readability, and focus on health and diet.',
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
        emit(ChatError(List.from(_messages), "Received an empty response."));
      }
    } catch (e) {

      emit(ChatError(List.from(_messages), "Failed to connect to NutriMind: $e"));
    }
  }

  Future<void> scanFood(Uint8List imageBytes) async {

    final userMessage = ChatMessage(
      text: "Scan my meal and estimate the macros.",
      isUser: true,
      imageBytes: imageBytes,
    );
    _messages.add(userMessage);
    emit(ChatLoading(List.from(_messages)));

    try {

      final prompt = "You are NutriMind, an expert AI nutritionist. Analyze the food in this image. Estimate the calories and provide a breakdown of macronutrients (Protein, Carbs, Fat). Format the response clearly using Markdown.";

      final content = Content.multi([
        TextPart(prompt),
        DataPart('image/jpeg', imageBytes),
      ]);


      final response = await _chatSession.sendMessage(content);
      final responseText = response.text;

      if (responseText != null) {

        final aiMessage = ChatMessage(text: responseText, isUser: false);
        _messages.add(aiMessage);
        emit(ChatUpdated(List.from(_messages)));
      } else {
        emit(ChatError(List.from(_messages), "Received an empty response."));
      }
    } catch (e) {
      emit(ChatError(List.from(_messages), "Failed to analyze image: $e"));
    }
  }
}