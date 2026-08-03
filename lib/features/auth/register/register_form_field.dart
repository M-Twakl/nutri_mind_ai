import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nutri_mind_ai/core/helpers/theme/widgets/glass_card.dart';
import 'package:nutri_mind_ai/core/helpers/theme/widgets/glass_text_field.dart';
import 'package:nutri_mind_ai/features/auth/controller/auth_cubit.dart';
import 'package:nutri_mind_ai/features/auth/register/register_button.dart';


class RegisterFormField extends StatefulWidget {
  const RegisterFormField({super.key, required this.isLoading});

  final bool isLoading;

  @override
  State<RegisterFormField> createState() => _RegisterFormFieldState();
}

class _RegisterFormFieldState extends State<RegisterFormField> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _fullNameControl = TextEditingController();
  bool _termsAccepted = false;

  @override
  void dispose() {
    _fullNameControl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AuthCubit>();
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
              controller: _fullNameControl,
              labelText: 'Full Name',
              hintText: 'John Doe',
              prefixIcon: Icons.person_outline,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Full name is required';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            GlassTextField(
              controller: cubit.emailControl,
              labelText: 'Email',
              hintText: 'john@example.com',
              prefixIcon: Icons.mail_outline,
              keyboardType: TextInputType.emailAddress,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Email is required';
                }
                if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
                  return 'Enter a valid email address';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            GlassTextField(
              controller: cubit.passwordControl,
              labelText: 'Password',
              hintText: '••••••••',
              prefixIcon: Icons.lock_outline,
              obscureText: true,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Password is required';
                }
                if (value.length < 6) {
                  return 'Password must be at least 6 characters';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            GlassTextField(
              controller: cubit.confirmPassword,
              labelText: 'Confirm Password',
              hintText: '••••••••',
              prefixIcon: Icons.lock_reset,
              obscureText: true,
              validator: (value) {
                if (value != cubit.passwordControl.text) {
                  return 'Passwords do not match';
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
                      text: 'I agree to the ',
                      style: textTheme.labelSmall?.copyWith(color: colorScheme.onSurfaceVariant),
                      children: [
                        TextSpan(
                          text: 'Terms and Conditions',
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
                      content: Text('Please accept the Terms and Conditions'),
                    ),
                  );
                  return;
                }
                if (_formKey.currentState!.validate()) {
                  cubit.signUp();
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
