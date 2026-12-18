import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nutri_mind_ai/features/auth/presentation/cubit/auth_form_cubit.dart';
import 'package:nutri_mind_ai/features/auth/register/register_footer.dart';
import 'package:nutri_mind_ai/features/auth/register/register_form_field.dart';
import 'package:nutri_mind_ai/features/auth/register/register_header.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      body: BlocConsumer<AuthFormCubit, AuthFormState>(
        listener: (context, state) {
          if (state is AuthFormFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: colorScheme.error,
              ),
            );
          }
        },
        builder: (context, state) {
          final isLoading = state is AuthFormLoading;

          return SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
                child: Column(
                  children: [
                    const RegisterHeader(),
                    const SizedBox(height: 24),
                    RegisterFormField(isLoading: isLoading),
                    const SizedBox(height: 24),
                    const RegisterFooter(),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
