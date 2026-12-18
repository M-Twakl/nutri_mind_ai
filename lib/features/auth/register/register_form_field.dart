import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nutri_mind_ai/core/helpers/theme/widgets/glass_card.dart';
import 'package:nutri_mind_ai/core/helpers/theme/widgets/glass_text_field.dart';
import 'package:nutri_mind_ai/core/localization/app_strings.dart';
import 'package:nutri_mind_ai/features/auth/presentation/cubit/auth_form_cubit.dart';
import 'package:nutri_mind_ai/features/auth/register/register_button.dart';

class RegisterFormField extends StatefulWidget {
  const RegisterFormField({super.key, required this.isLoading});

  final bool isLoading;

  @override
  State<RegisterFormField> createState() => _RegisterFormFieldState();
}

class _RegisterFormFieldState extends State<RegisterFormField> {
  final _formKey = GlobalKey<FormState>();
  final _fullNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool _termsAccepted = false;
  bool _isPasswordObscured = true;
  bool _isConfirmObscured = true;

  @override
  void dispose() {
    _fullNameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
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
              controller: _fullNameController,
              labelText: AppStrings.fullName,
              hintText: AppStrings.fullNameHint,
              prefixIcon: Icons.person_outline,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return AppStrings.fullNameRequired;
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            GlassTextField(
              controller: _emailController,
              labelText: AppStrings.email,
              hintText: AppStrings.emailHint,
              prefixIcon: Icons.mail_outline,
              keyboardType: TextInputType.emailAddress,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return AppStrings.emailRequired;
                }
                if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$')
                    .hasMatch(value.trim())) {
                  return AppStrings.enterValidEmail;
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            GlassTextField(
              controller: _passwordController,
              labelText: AppStrings.password,
              hintText: AppStrings.passwordHint,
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
            const SizedBox(height: 16),
            GlassTextField(
              controller: _confirmPasswordController,
              labelText: AppStrings.confirmPassword,
              hintText: AppStrings.passwordHint,
              prefixIcon: Icons.lock_reset,
              obscureText: _isConfirmObscured,
              suffixIcon: IconButton(
                icon: Icon(
                  _isConfirmObscured
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                  color: colorScheme.onSurfaceVariant,
                ),
                onPressed: () {
                  setState(() {
                    _isConfirmObscured = !_isConfirmObscured;
                  });
                },
              ),
              validator: (value) {
                if (value != _passwordController.text) {
                  return AppStrings.passwordsDoNotMatch;
                }
                return null;
              },
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Checkbox(
                  value: _termsAccepted,
                  activeColor: colorScheme.primaryContainer,
                  onChanged: (val) {
                    setState(() {
                      _termsAccepted = val ?? false;
                    });
                  },
                ),
                Expanded(
                  child: Text.rich(
                    TextSpan(
                      text: AppStrings.iAgreeToThe,
                      style: textTheme.labelSmall
                          ?.copyWith(color: colorScheme.onSurfaceVariant),
                      children: [
                        TextSpan(
                          text: AppStrings.termsAndConditions,
                          style: TextStyle(
                            color: colorScheme.primary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            RegisterButton(
              isLoading: widget.isLoading,
              onPressed: () {
                if (!_termsAccepted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(AppStrings.acceptTermsPrompt),
                    ),
                  );
                  return;
                }
                if (_formKey.currentState!.validate()) {
                  cubit.signUp(
                    fullName: _fullNameController.text.trim(),
                    email: _emailController.text.trim(),
                    password: _passwordController.text,
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
