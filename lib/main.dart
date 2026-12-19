import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:go_router/go_router.dart';
import 'package:nutri_mind_ai/core/di/injection_container.dart';
import 'package:nutri_mind_ai/core/helpers/theme/app_theme.dart';
import 'package:nutri_mind_ai/core/helpers/theme/theme_cubit.dart';
import 'package:nutri_mind_ai/core/localization/app_strings.dart';
import 'package:nutri_mind_ai/core/routing/app_router.dart';
import 'package:nutri_mind_ai/features/auth/presentation/cubit/auth_session_cubit.dart';
import 'package:nutri_mind_ai/features/challenges/presentation/cubit/challenges_cubit.dart';
import 'package:nutri_mind_ai/features/nutrition/presentation/cubit/nutrition_cubit.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await dotenv.load(fileName: '.env');

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  await initDependencies();

  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late final AuthSessionCubit _authSessionCubit;
  late final ThemeCubit _themeCubit;
  late final NutritionCubit _nutritionCubit;
  late final ChallengesCubit _challengesCubit;
  late final GoRouter _router;

  @override
  void initState() {
    super.initState();
    _authSessionCubit = sl<AuthSessionCubit>();
    _themeCubit = sl<ThemeCubit>();
    _nutritionCubit = sl<NutritionCubit>();
    _challengesCubit = sl<ChallengesCubit>();
    _router = AppRouter.createRouter(_authSessionCubit);
  }

  @override
  void dispose() {
    _router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: _authSessionCubit),
        BlocProvider.value(value: _themeCubit),
        BlocProvider.value(value: _nutritionCubit),
        BlocProvider.value(value: _challengesCubit),
      ],
      child: BlocListener<AuthSessionCubit, AuthSessionState>(
        listener: (context, authState) {
          if (authState is AuthAuthenticated) {
            _nutritionCubit.startWatching(
              uid: authState.user.uid,
              email: authState.user.email,
              displayName: authState.user.displayName,
            );
            _challengesCubit.startWatching(authState.user.uid);
          } else if (authState is AuthUnauthenticated) {
            _nutritionCubit.clear();
            _challengesCubit.clear();
          }
        },
        child: BlocBuilder<ThemeCubit, ThemeMode>(
          builder: (context, themeMode) {
            return MaterialApp.router(
              title: AppStrings.appName,
              debugShowCheckedModeBanner: false,
              themeMode: themeMode,
              theme: AppTheme.lightTheme,
              darkTheme: AppTheme.darkTheme,
              routerConfig: _router,
            );
          },
        ),
      ),
    );
  }
}
