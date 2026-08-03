import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nutri_mind_ai/features/auth/controller/auth_cubit.dart';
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
      body: BlocConsumer<AuthCubit, AuthState>(
        listener: (context, state) {
          if (state is SignupFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.msg),
                backgroundColor: colorScheme.error,
              ),
            );
          }
        },
        builder: (context, state) {
          final isLoading = state is SignupLoading;

          return SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
                child: Column(
                  children: [
                    RegisterHeader(),
                    SizedBox(height: 24),
                    RegisterFormField(isLoading: isLoading),
                    SizedBox(height: 24),
                    RegisterFooter(),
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
