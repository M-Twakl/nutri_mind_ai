import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nutri_mind_ai/core/localization/app_strings.dart';
import 'package:nutri_mind_ai/features/auth/presentation/cubit/auth_session_cubit.dart';
import 'package:nutri_mind_ai/features/splash/background_circle.dart';
import 'package:nutri_mind_ai/features/splash/glowing_logo.dart';
import 'package:nutri_mind_ai/features/splash/gradient_text.dart';
import 'package:nutri_mind_ai/features/splash/loading_indicator.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _initializeApp();
  }

  Future<void> _initializeApp() async {
    await Future.delayed(const Duration(seconds: 2));
    if (mounted) {
      context.read<AuthSessionCubit>().checkAuthStatus();
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      body: Stack(
        children: [
          BackgroundCircle(),
          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(vertical: 24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    GlowingLogo()
                        .animate()
                        .fadeIn(duration: 800.ms)
                        .slideY(begin: 0.2, end: 0, curve: Curves.easeOutCubic),
                    SizedBox(height: 24),
                    GradientText(text: AppStrings.appName)
                        .animate(delay: 200.ms)
                        .fadeIn(duration: 800.ms)
                        .slideY(begin: 0.2, end: 0, curve: Curves.easeOutCubic),
                    SizedBox(height: 8),
                    Text(
                      AppStrings.appTagline,
                      style: textTheme.bodyLarge?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                        letterSpacing: 1.2,
                      ),
                    ).animate(delay: 200.ms).fadeIn(duration: 800.ms),
                    SizedBox(height: 48),
                    Opacity(
                      opacity: 0.8,
                      child: Image.asset(
                        'assets/images/vibe.png',
                        height: 200,
                        fit: BoxFit.contain,
                      ),
                    ).animate(delay: 400.ms).fadeIn(duration: 1000.ms),
                    SizedBox(height: 48),
                    LoadingIndicator()
                        .animate(delay: 400.ms)
                        .fadeIn(duration: 800.ms),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}