import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:nutri_mind_ai/features/auth/controller/auth_cubit.dart';
import 'package:nutri_mind_ai/features/auth/login/login_view.dart';
import 'package:nutri_mind_ai/features/auth/register/register_view.dart';
import 'package:nutri_mind_ai/features/home_nav/home_nav.dart';
import 'package:nutri_mind_ai/features/home_nav/screens/challenges/challenges_view.dart';
import 'package:nutri_mind_ai/features/home_nav/screens/chat/ai_chat_view.dart';
import 'package:nutri_mind_ai/features/home_nav/screens/chat/controller/chat_cubit.dart';
import 'package:nutri_mind_ai/features/home_nav/screens/home/home_view.dart';
import 'package:nutri_mind_ai/features/home_nav/screens/profile/profile_view.dart';
import 'package:nutri_mind_ai/features/scanner/scanner_view.dart';
import 'package:nutri_mind_ai/features/settings/settings_view.dart';
import 'package:nutri_mind_ai/features/splash/splash_screen.dart';


class CubitListenable<T> extends ChangeNotifier {
  CubitListenable(Stream<T> stream) {
    _subscription = stream.listen((_) => notifyListeners());
  }

  late final StreamSubscription<T> _subscription;

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}

class AppRouter {
  static GoRouter createRouter(AuthCubit authCubit) {
    return GoRouter(
      initialLocation: '/splash',
      refreshListenable: CubitListenable<AuthState>(authCubit.stream),
      redirect: (context, state) {
        final authState = authCubit.state;
        final isGoingToSplash = state.matchedLocation == '/splash';
        final isGoingToLogin = state.matchedLocation == '/login';
        final isGoingToRegister = state.matchedLocation == '/register';


        if (authState is AuthInitial) {
          return '/splash';
        }

        if (authState is Authenticated ||
            authState is LoginSuccess ||
            authState is SignupSuccess) {
          if (isGoingToSplash || isGoingToLogin || isGoingToRegister) {
            return '/home';
          }
        }

        if (authState is Unauthenticated ||
            authState is LoginFailure ||
            authState is SignupFailure) {
          if (!isGoingToLogin && !isGoingToRegister) {
            return '/login';
          }
        }

        return null;
      },
      routes: [
        GoRoute(
          path: '/splash',
          builder: (context, state) => const SplashScreen(),
        ),
        GoRoute(
          path: '/login',
          builder: (context, state) => const LoginScreen(),
        ),
        GoRoute(
          path: '/register',
          builder: (context, state) => const RegisterScreen(),
        ),
        GoRoute(
          path: '/scanner',
          builder: (context, state) => const ScannerScreen(),
        ),
        GoRoute(
          path: '/settings',
          builder: (context, state) => const SettingsScreen(),
        ),

        StatefulShellRoute.indexedStack(
          builder: (context, state, navigationShell) {
            return BlocProvider(
              create: (context) => ChatCubit(),
              child: HomeNav(navigationShell: navigationShell),
            );
          },
          branches: [
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: '/home',
                  builder: (context, state) => const HomeScreen(),
                ),
              ],
            ),

            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: '/chat',
                  builder: (context, state) => const AiChatScreen(),
                ),
              ],
            ),

            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: '/challenges',
                  builder: (context, state) => const ChallengesScreen(),
                ),
              ],
            ),

            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: '/profile',
                  builder: (context, state) => const ProfileScreen(),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}