import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class BackgroundCircle extends StatelessWidget {
  const BackgroundCircle({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Center(
      child:
      Container(
        width: 600,
        height: 600,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: colorScheme.primary.withOpacity(0.15),
        ),
      )
          .animate(
        onPlay: (controller) => controller.repeat(reverse: true),
      )
          .scale(
        begin: const Offset(1.0, 1.0),
        end: const Offset(1.1, 1.1),
        duration: 1500.ms,
      )
          .fadeIn(duration: 1500.ms),
    );
  }
}
