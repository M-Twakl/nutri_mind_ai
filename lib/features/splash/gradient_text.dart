import 'package:flutter/material.dart';

class GradientText extends StatelessWidget {
  const GradientText({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    return ShaderMask(
      shaderCallback: (bounds) => LinearGradient(
        colors: [colorScheme.primaryContainer, colorScheme.secondary],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ).createShader(Rect.fromLTWH(0, 0, bounds.width, bounds.height)),
      child: Text(
        text,
        style: textTheme.displayLarge?.copyWith(color: Colors.white),
      ),
    );
  }
}
