import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:nutri_mind_ai/features/home_nav/screens/chat/controller/chat_cubit.dart';

class ScanButton extends StatelessWidget {
  const ScanButton({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.only(bottom: 90.0),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          gradient: LinearGradient(
            colors: [colorScheme.primaryContainer, colorScheme.secondary],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: [
            BoxShadow(
              color: colorScheme.primary.withOpacity(0.4),
              blurRadius: 20,
              offset: const Offset(0, 8),
            )
          ],
        ),
        child: FloatingActionButton.extended(
          onPressed: () async {
            final Uint8List? imageBytes = await context.push<Uint8List?>('/scanner');
            if (imageBytes != null && context.mounted) {

              context.read<ChatCubit>().scanFood(imageBytes);
              context.go('/chat');
            }
          },
          backgroundColor: Colors.transparent,
          elevation: 0,
          icon: Icon(Icons.document_scanner_outlined, color: colorScheme.onPrimary),
          label: Text(
            'Scan Food',
            style: TextStyle(color: colorScheme.onPrimary, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
}
