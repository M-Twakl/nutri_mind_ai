import 'package:flutter/material.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import 'package:nutri_mind_ai/models/chat_message.dart';

class ChatMessageBubble extends StatelessWidget {
  final ChatMessage message;

  const ChatMessageBubble({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Row(
        mainAxisAlignment: message.isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!message.isUser) _buildAIAvatar(context),
          Flexible(
            child: Container(
              margin: EdgeInsets.only(
                left: message.isUser ? 48 : 16,
                right: message.isUser ? 16 : 48,
              ),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: message.isUser ? null : colorScheme.surfaceVariant,
                gradient: message.isUser ? LinearGradient(
                  colors: [colorScheme.primaryContainer, colorScheme.secondary],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ) : null,
                borderRadius: BorderRadius.circular(24).copyWith(
                  topLeft: !message.isUser ? const Radius.circular(0) : null,
                  topRight: message.isUser ? const Radius.circular(0) : null,
                ),
                border: message.isUser ? null : Border.all(color: colorScheme.outlineVariant.withOpacity(0.1)),
                boxShadow: [
                  BoxShadow(
                    color: message.isUser
                        ? colorScheme.primary.withOpacity(0.2)
                        : Colors.black.withOpacity(0.05),
                    blurRadius: 20,
                    offset: const Offset(0, 4),
                  )
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (message.imageBytes != null) ...[
                    ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Image.memory(
                        message.imageBytes!,
                        width: 200,
                        height: 200,
                        fit: BoxFit.cover,
                      ),
                    ),
                    SizedBox(height: 12),
                  ],
                  message.isUser
                      ? Text(
                    message.text,
                    style: textTheme.bodyMedium?.copyWith(
                      color: colorScheme.onPrimary,
                      fontWeight: FontWeight.w600,
                    ),
                  )
                      : MarkdownBody(
                    data: message.text,
                    styleSheet: MarkdownStyleSheet(
                      p: textTheme.bodyMedium?.copyWith(
                        color: colorScheme.onSurface,
                        height: 1.5,
                      ),
                      strong: TextStyle(color: colorScheme.primary),
                      listBullet: TextStyle(color: colorScheme.primary),
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (message.isUser) _buildUserAvatar(context),
        ],
      ),
    );
  }

  Widget _buildAIAvatar(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: colorScheme.surfaceVariant,
        border: Border.all(color: colorScheme.primary.withOpacity(0.2)),
        boxShadow: [
          BoxShadow(
            color: colorScheme.primary.withOpacity(0.15),
            blurRadius: 15,
            offset: const Offset(0, 4),
          )
        ],
        image: const DecorationImage(
          image: AssetImage('assets/images/vibe.png'),
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  Widget _buildUserAvatar(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Container(
      width: 32,
      height: 32,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: colorScheme.primary.withOpacity(0.3)),
        image: const DecorationImage(
          image: AssetImage('assets/images/profile.png'),
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}