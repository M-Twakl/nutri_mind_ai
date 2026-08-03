import 'package:flutter/material.dart';
import 'package:nutri_mind_ai/features/home_nav/screens/chat/bouncing_dot.dart';

class TypingIndicator extends StatelessWidget {
  const TypingIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: colorScheme.surfaceVariant,
              border: Border.all(color: colorScheme.primary.withOpacity(0.2)),
              image: const DecorationImage(
                image: AssetImage('assets/images/vibe.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(width: 16),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: colorScheme.surfaceVariant,
              borderRadius: BorderRadius.circular(24).copyWith(topLeft: const Radius.circular(0)),
              border: Border.all(color: Colors.white.withOpacity(0.05)),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                BouncingDot(delay: 0),
                SizedBox(width: 4),
                BouncingDot(delay: 200),
                SizedBox(width: 4),
                BouncingDot(delay: 400),
              ],
            ),
          ),
        ],
      ),
    );
  }
}