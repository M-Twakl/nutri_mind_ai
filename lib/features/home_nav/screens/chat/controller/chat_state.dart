part of 'chat_cubit.dart';

@immutable
sealed class ChatState extends Equatable {
  final List<ChatMessage> messages;
  const ChatState(this.messages);

  @override
  List<Object?> get props => [messages];
}

final class ChatInitial extends ChatState {
  ChatInitial() : super([
    ChatMessage(
      text: "Hello! I'm NutriMind, your personal wellness assistant. How can I help you today?\n\nYou can ask me to log a meal, analyze your macros, or suggest a recipe based on what's in your fridge.",
      isUser: false,
    )
  ]);
}

final class ChatUpdated extends ChatState {
  const ChatUpdated(super.messages);
}

final class ChatLoading extends ChatState {
  const ChatLoading(super.messages);
}

final class ChatError extends ChatState {
  final String error;
  const ChatError(super.messages, this.error);

  @override
  List<Object?> get props => [messages, error];
}
