import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nutri_mind_ai/core/helpers/theme/widgets/glass_card.dart';
import 'package:nutri_mind_ai/core/helpers/theme/widgets/glass_text_field.dart';
import 'package:nutri_mind_ai/core/localization/app_strings.dart';
import 'package:nutri_mind_ai/features/auth/login/login_button.dart';
import 'package:nutri_mind_ai/features/auth/login/social_login_row.dart';
import 'package:nutri_mind_ai/features/auth/presentation/cubit/auth_form_cubit.dart';

class LoginFormField extends StatefulWidget {
  const LoginFormField({super.key, required this.isLoading});

  final bool isLoading;

  @override
  State<LoginFormField> createState() => _LoginFormFieldState();
}

class _LoginFormFieldState extends State<LoginFormField> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isPasswordObscured = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  String? _validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return AppStrings.emailRequired;
    }
    if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value.trim())) {
      return AppStrings.enterValidEmail;
    }
    return null;
  }

  Future<void> _showForgotPasswordDialog() async {
    final authFormCubit = context.read<AuthFormCubit>();
    final email = await showDialog<String>(
      context: context,
      builder: (_) => _ForgotPasswordDialog(
        initialEmail: _emailController.text.trim(),
        validator: _validateEmail,
      ),
    );

    if (email != null && email.isNotEmpty) {
      authFormCubit.resetPassword(email);
    }
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AuthFormCubit>();
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return GlassCard(
      borderRadius: 24,
      padding: const EdgeInsets.all(24),
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            GlassTextField(
              controller: _emailController,
              labelText: AppStrings.emailAddress,
              hintText: AppStrings.enterEmail,
              prefixIcon: Icons.email_outlined,
              keyboardType: TextInputType.emailAddress,
              validator: _validateEmail,
            ),
            const SizedBox(height: 16),
            GlassTextField(
              controller: _passwordController,
              labelText: AppStrings.password,
              hintText: AppStrings.enterPassword,
              prefixIcon: Icons.lock_outline,
              obscureText: _isPasswordObscured,
              suffixIcon: IconButton(
                icon: Icon(
                  _isPasswordObscured
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                  color: colorScheme.onSurfaceVariant,
                ),
                onPressed: () {
                  setState(() {
                    _isPasswordObscured = !_isPasswordObscured;
                  });
                },
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return AppStrings.passwordRequired;
                }
                if (value.length < 8) {
                  return AppStrings.passwordMinLength;
                }
                return null;
              },
            ),
            const SizedBox(height: 4),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: widget.isLoading ? null : _showForgotPasswordDialog,
                child: Text(
                  AppStrings.forgotPassword,
                  style: textTheme.labelSmall?.copyWith(
                    color: colorScheme.secondary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            LoginButton(
              isLoading: widget.isLoading,
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  cubit.login(
                    email: _emailController.text.trim(),
                    password: _passwordController.text,
                  );
                }
              },
            ),
            const SizedBox(height: 20),
            const SocialLoginRow(),
          ],
        ),
      ),
    );
  }
}

class _ForgotPasswordDialog extends StatefulWidget {
  final String initialEmail;
  final String? Function(String?) validator;

  const _ForgotPasswordDialog({
    required this.initialEmail,
    required this.validator,
  });

  @override
  State<_ForgotPasswordDialog> createState() => _ForgotPasswordDialogState();
}

class _ForgotPasswordDialogState extends State<_ForgotPasswordDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _emailController;

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController(text: widget.initialEmail);
  }

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return AlertDialog(
      backgroundColor: colorScheme.surfaceContainer,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
        side: BorderSide(
          color: colorScheme.outlineVariant.withValues(alpha: 0.4),
        ),
      ),
      title: Text(
        AppStrings.resetPasswordTitle,
        style: textTheme.titleLarge?.copyWith(
          color: colorScheme.onSurface,
          fontWeight: FontWeight.bold,
        ),
      ),
      content: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                AppStrings.resetPasswordSubtitle,
                style: textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 16),
              GlassTextField(
                controller: _emailController,
                labelText: AppStrings.emailAddress,
                hintText: AppStrings.enterEmail,
                prefixIcon: Icons.email_outlined,
                keyboardType: TextInputType.emailAddress,
                validator: widget.validator,
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () {
            FocusScope.of(context).unfocus();
            Navigator.of(context).pop();
          },
          child: Text(
            AppStrings.cancel,
            style: TextStyle(color: colorScheme.onSurfaceVariant),
          ),
        ),
        ElevatedButton(
          onPressed: () {
            if (_formKey.currentState!.validate()) {
              final email = _emailController.text.trim();
              FocusScope.of(context).unfocus();
              Navigator.of(context).pop(email);
            }
          },
          child: const Text(AppStrings.sendResetLink),
        ),
      ],
    );
  }
}
