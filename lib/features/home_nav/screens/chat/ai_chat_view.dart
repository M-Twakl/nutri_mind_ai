import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:nutri_mind_ai/features/home_nav/screens/chat/chat_input_area.dart';
import 'package:nutri_mind_ai/features/home_nav/screens/chat/chat_message_bubble.dart';
import 'package:nutri_mind_ai/features/home_nav/screens/chat/controller/chat_cubit.dart';
import 'package:nutri_mind_ai/features/home_nav/screens/chat/typing_indicator.dart';


class AiChatScreen extends StatefulWidget {
  const AiChatScreen({super.key});

  @override
  State<AiChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<AiChatScreen> {
  final ScrollController _scrollController = ScrollController();

  Future<void> _handlePickImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);

    if (image != null) {
      final bytes = await image.readAsBytes();
      if (mounted) {
        context.read<ChatCubit>().scanFood(bytes);
      }
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme
        .of(context)
        .colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.background,
      body: BlocConsumer<ChatCubit, ChatState>(
        listener: (context, state) {
          if (state is ChatUpdated || state is ChatLoading ||
              state is ChatError) {
            _scrollToBottom();
          }
          if (state is ChatError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.error),
                backgroundColor: colorScheme.error,
              ),
            );
          }
        },
        builder: (context, state) {
          return Stack(
            children: [
              ListView.builder(
                controller: _scrollController,
                padding: const EdgeInsets.only(
                  top: 100,
                  bottom: 180,
                  left: 16,
                  right: 16,
                ),
                itemCount: state.messages.length +
                    (state is ChatLoading ? 1 : 0),
                itemBuilder: (context, index) {

                  if (index == state.messages.length && state is ChatLoading) {
                    return const TypingIndicator();
                  }
                  final message = state.messages[index];
                  return ChatMessageBubble(message: message);
                },
              ),
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: ChatInputArea(
                  onSendMessage: (text) {
                    context.read<ChatCubit>().sendMessage(text);
                  },
                  onPickImage: _handlePickImage,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}