import 'package:flutter/material.dart';

class MacroIndicator extends StatelessWidget {
  const MacroIndicator({super.key, required this.label, required this.current, required this.total, required this.color});

  final String label;
  final int current;
  final int total;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: textTheme.labelMedium?.copyWith(color: colorScheme.onSurface)),
            Text('${current}g / ${total}g', style: textTheme.labelMedium?.copyWith(color: colorScheme.onSurfaceVariant)),
          ],
        ),
        const SizedBox(height: 8),
        LinearProgressIndicator(
          value: total <= 0 ? 0.0 : (current / total).clamp(0.0, 1.0),
          backgroundColor: color.withValues(alpha: 0.15),
          color: color,
          minHeight: 8,
          borderRadius: BorderRadius.circular(4),
        ),
      ],
    );
  }
}
