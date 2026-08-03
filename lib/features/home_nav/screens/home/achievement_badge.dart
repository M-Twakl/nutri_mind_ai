import 'package:flutter/material.dart';

class AchievementBadge extends StatelessWidget {
  const AchievementBadge({super.key, required this.icon, required this.color, required this.isActive});

  final IconData icon;
  final Color color;
  final bool isActive;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: colorScheme.surfaceVariant,
        shape: BoxShape.circle,
        border: Border.all(
          color: isActive ? color.withOpacity(0.3) : Colors.white.withOpacity(0.1),
        ),
        boxShadow: isActive
            ? [BoxShadow(color: color.withOpacity(0.2), blurRadius: 10, spreadRadius: 0)]
            : null,
      ),
      child: Icon(
        icon,
        color: isActive ? color : color.withOpacity(0.5),
        size: 20,
      ),
    );
  }
}
