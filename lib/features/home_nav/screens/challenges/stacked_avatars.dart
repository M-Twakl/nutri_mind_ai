import 'package:flutter/material.dart';

class StackedAvatars extends StatelessWidget {
  const StackedAvatars({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    const double size = 28;
    const String avatarUrl = 'https://lh3.googleusercontent.com/aida-public/AB6AXuDR1SOd3t3E3QzzjyaBYVXvMQmwtZtUlSS7rn1JWXtCdOQ8HZID3PinSJcQ90O77bc9Ic2nymRXPDYzqw7TRCQ2nLIKuFLY4lBgKx5pdT5OWuE3mJnd2ZBsuwaLxeOnxHb9cXPMOgZy33xlN66-XTeAUp0Jh8-JsR2ExpxGjECBh4OxZ4wW9oJ9bYNcwV6Yzs2Xh8nEdsoGA-tK0S9F3zIHgpRCMsSXivaldSC-020qT5ZVg7Z13VDU5A';

    return SizedBox(
      width: size * 2.5,
      height: size,
      child: Stack(
        children: [
          Positioned(
            left: 0,
            child: CircleAvatar(radius: size / 2, backgroundImage: const NetworkImage(avatarUrl)),
          ),
          Positioned(
            left: size * 0.6,
            child: CircleAvatar(radius: size / 2, backgroundImage: const NetworkImage(avatarUrl)),
          ),
          Positioned(
            left: size * 1.2,
            child: CircleAvatar(radius: size / 2, backgroundImage: const NetworkImage(avatarUrl)),
          ),
          Positioned(
            left: size * 1.8,
            child: CircleAvatar(
              radius: size / 2,
              backgroundColor: colorScheme.primary,
              child: Text('XP', style: TextStyle(color: colorScheme.surface, fontSize: 10, fontWeight: FontWeight.bold)),
            ),
          ),
        ],
      ),
    );
  }
}