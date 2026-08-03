import 'package:flutter/material.dart';

class ChatInputArea extends StatefulWidget {
  final Function(String) onSendMessage;
  final VoidCallback onPickImage;

  const ChatInputArea({super.key, required this.onSendMessage, required this.onPickImage});

  @override
  State<ChatInputArea> createState() => _ChatInputAreaState();
}

class _ChatInputAreaState extends State<ChatInputArea> {
  final TextEditingController _controller = TextEditingController();

  void _handleSend() {
    if (_controller.text.trim().isNotEmpty) {
      widget.onSendMessage(_controller.text);
      _controller.clear();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.only(top: 32, bottom: 24, left: 16, right: 16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.bottomCenter,
          end: Alignment.topCenter,
          colors: [
            colorScheme.surface,
            colorScheme.surface.withOpacity(0.9),
            colorScheme.surface.withOpacity(0.0),
          ],
        ),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildSuggestions(context),
            const SizedBox(height: 16),
            _buildInputBar(context),
          ],
        ),
      ),
    );
  }

  Widget _buildSuggestions(BuildContext context) {
    final suggestions = [
      {'icon': Icons.photo_camera_outlined, 'text': 'Scan my meal'},
      {'icon': Icons.restaurant_menu, 'text': 'Dinner ideas'},
      {'icon': Icons.trending_up, 'text': 'Check my goals'},
      {'icon': Icons.water_drop_outlined, 'text': 'Log water'},
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      child: Row(
        children: suggestions.map((s) => Padding(
          padding: const EdgeInsets.only(right: 12),
          child: _buildChip(context, s['icon'] as IconData, s['text'] as String),
        )).toList(),
      ),
    );
  }

  Widget _buildChip(BuildContext context, IconData icon, String text) {
    final colorScheme = Theme.of(context).colorScheme;

    return InkWell(
      onTap: () {
        _controller.text = text;
      },
      borderRadius: BorderRadius.circular(24),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: colorScheme.primary.withOpacity(0.1),
          border: Border.all(color: colorScheme.primary.withOpacity(0.2)),
          borderRadius: BorderRadius.circular(24),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: colorScheme.primary, size: 16),
            const SizedBox(width: 8),
            Text(
              text,
              style: TextStyle(
                color: colorScheme.primary,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInputBar(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: colorScheme.surfaceVariant,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: colorScheme.outlineVariant.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          IconButton(
            icon: Icon(Icons.add_photo_alternate_outlined, color: colorScheme.onSurfaceVariant),
            onPressed: widget.onPickImage,
          ),
          Expanded(
            child: TextField(
              controller: _controller,
              style: TextStyle(color: colorScheme.onSurface),
              decoration: InputDecoration(
                hintText: 'Message NutriMind...',
                hintStyle: TextStyle(color: colorScheme.onSurfaceVariant.withOpacity(0.5)),
                border: InputBorder.none,
                isDense: true,
                contentPadding: const EdgeInsets.symmetric(horizontal: 12),
              ),
              onSubmitted: (_) => _handleSend(),
            ),
          ),
          IconButton(
            icon: Icon(Icons.mic_none, color: colorScheme.onSurfaceVariant),
            onPressed: () {},
          ),
          Container(
            margin: const EdgeInsets.only(left: 4),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [colorScheme.primaryContainer, colorScheme.secondary],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: colorScheme.primary.withOpacity(0.3),
                  blurRadius: 15,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: IconButton(
              icon: Icon(Icons.send, color: colorScheme.onPrimary),
              onPressed: _handleSend,
            ),
          ),
        ],
      ),
    );
  }
}