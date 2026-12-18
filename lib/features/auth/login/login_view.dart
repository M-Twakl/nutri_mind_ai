import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nutri_mind_ai/core/localization/app_strings.dart';
import 'package:nutri_mind_ai/features/auth/login/login_footer.dart';
import 'package:nutri_mind_ai/features/auth/login/login_form_field.dart';
import 'package:nutri_mind_ai/features/auth/login/login_header.dart';
import 'package:nutri_mind_ai/features/auth/presentation/cubit/auth_form_cubit.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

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
          } else if (state is ResetPasswordSent) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: const Text(AppStrings.resetPasswordSuccess),
                backgroundColor: colorScheme.primaryContainer,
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
                    const LoginHeader(),
                    const SizedBox(height: 24),
                    LoginFormField(isLoading: isLoading),
                    const SizedBox(height: 24),
                    const LoginFooter(),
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
