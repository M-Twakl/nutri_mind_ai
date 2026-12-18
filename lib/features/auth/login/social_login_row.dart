import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:nutri_mind_ai/core/localization/app_strings.dart';
import 'package:nutri_mind_ai/features/auth/presentation/cubit/auth_form_cubit.dart';

class SocialLoginRow extends StatelessWidget {
  const SocialLoginRow({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Column(
      children: [
        Row(
          children: [
            Expanded(child: Divider(color: colorScheme.outlineVariant.withOpacity(0.5), thickness: 1)),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                AppStrings.orContinueWith,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                  letterSpacing: 1.2,
                ),
              ),
            ),
            Expanded(child: Divider(color: colorScheme.outlineVariant.withOpacity(0.5), thickness: 1)),
          ],
        ),
        const SizedBox(height: 24),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildSocialButton(
              context: context,
              icon: 'assets/icons/google.svg',
              onTap: () => context.read<AuthFormCubit>().signInWithGoogle(),
            ),
            const SizedBox(width: 20),
            _buildSocialButton(
              context: context,
              icon: 'assets/icons/facebook.svg',
              onTap: () => context.read<AuthFormCubit>().signInWithFacebook(),
            ),
            const SizedBox(width: 20),
            _buildSocialButton(
              context: context,
              icon: 'assets/icons/microsoft.svg',
              onTap: () => context.read<AuthFormCubit>().signInWithMicrosoft(),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSocialButton({
    required BuildContext context,
    required String icon,
    required VoidCallback onTap,
  }) {
    final colorScheme = Theme.of(context).colorScheme;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        width: 60,
        height: 60,
        decoration: BoxDecoration(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: colorScheme.outlineVariant),
        ),
        child: Center(
          child: SvgPicture.asset(
            icon,
            height: 30,
            width: 30,
          ),
        ),
      ),
    );
  }
}