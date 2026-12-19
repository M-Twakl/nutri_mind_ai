import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:nutri_mind_ai/core/helpers/theme/widgets/glass_card.dart';
import 'package:nutri_mind_ai/core/localization/app_strings.dart';
import 'package:nutri_mind_ai/features/auth/presentation/cubit/auth_session_cubit.dart';
import 'package:nutri_mind_ai/features/nutrition/presentation/cubit/nutrition_cubit.dart';

ImageProvider resolveUserAvatarProvider(String? photoUrl) {
  if (photoUrl != null && photoUrl.startsWith('data:image')) {
    try {
      final commaIndex = photoUrl.indexOf(',');
      if (commaIndex != -1) {
        final bytes = base64Decode(photoUrl.substring(commaIndex + 1));
        return MemoryImage(bytes);
      }
    } catch (_) {
      // Fallback to default asset on malformed base64.
    }
  } else if (photoUrl != null && photoUrl.startsWith('http')) {
    return NetworkImage(photoUrl);
  }
  return const AssetImage('assets/images/profile.png');
}

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key});

  Future<void> _pickAndSavePhoto(BuildContext context) async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(
      source: ImageSource.gallery,
      maxWidth: 400,
      imageQuality: 75,
    );
    if (picked == null || !context.mounted) return;

    final bytes = await picked.readAsBytes();
    final dataUri = 'data:image/jpeg;base64,${base64Encode(bytes)}';
    if (!context.mounted) return;

    final ok = await context
        .read<NutritionCubit>()
        .updateProfileDetails(photoUrl: dataUri);

    if (context.mounted && ok) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text(AppStrings.profileUpdated)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final authState = context.watch<AuthSessionCubit>().state;
    final nutritionState = context.watch<NutritionCubit>().state;

    final authUser = authState is AuthAuthenticated ? authState.user : null;
    final profile =
        nutritionState is NutritionLoaded ? nutritionState.profile : null;

    final displayName = (profile?.displayName.isNotEmpty ?? false)
        ? profile!.displayName
        : (authUser?.displayName?.isNotEmpty ?? false)
            ? authUser!.displayName!
            : 'NutriMind User';

    final email = (profile?.email.isNotEmpty ?? false)
        ? profile!.email
        : (authUser?.email ?? '');

    final photoUrl = profile?.photoUrl ?? authUser?.photoUrl;
    final level = profile?.level ?? 1;
    final xpInLevel = profile?.xpInCurrentLevel ?? 0;
    final xpTarget = profile?.xpForNextLevel ?? 500;

    return GlassCard(
      child: Column(
        children: [
          Stack(
            alignment: Alignment.bottomRight,
            children: [
              Container(
                width: 120,
                height: 120,
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: [colorScheme.primaryContainer, colorScheme.secondary],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    image: DecorationImage(
                      image: resolveUserAvatarProvider(photoUrl),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
              GestureDetector(
                onTap: () => _pickAndSavePhoto(context),
                child: Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: colorScheme.surface,
                    shape: BoxShape.circle,
                    border: Border.all(color: colorScheme.primary, width: 2),
                  ),
                  child: Icon(Icons.edit, color: colorScheme.primary, size: 16),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            displayName,
            style: textTheme.headlineMedium?.copyWith(
              color: colorScheme.onSurface,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            email,
            style: textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Level $level Explorer',
                style:
                    textTheme.labelMedium?.copyWith(color: colorScheme.primary),
              ),
              Text(
                '$xpInLevel / $xpTarget XP',
                style: textTheme.labelSmall
                    ?.copyWith(color: colorScheme.onSurfaceVariant),
              ),
            ],
          ),
          const SizedBox(height: 8),
          LinearProgressIndicator(
            value: xpTarget <= 0 ? 0.0 : (xpInLevel / xpTarget).clamp(0.0, 1.0),
            backgroundColor: colorScheme.primary.withValues(alpha: 0.15),
            color: colorScheme.primary,
            minHeight: 8,
            borderRadius: BorderRadius.circular(4),
          ),
        ],
      ),
    );
  }
}
