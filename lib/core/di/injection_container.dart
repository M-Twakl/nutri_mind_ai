import 'package:get_it/get_it.dart';
import 'package:nutri_mind_ai/core/helpers/theme/theme_cubit.dart';
import 'package:nutri_mind_ai/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:nutri_mind_ai/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:nutri_mind_ai/features/auth/domain/repositories/auth_repository.dart';
import 'package:nutri_mind_ai/features/auth/domain/usecases/auth_usecases.dart';
import 'package:nutri_mind_ai/features/auth/presentation/cubit/auth_form_cubit.dart';
import 'package:nutri_mind_ai/features/auth/presentation/cubit/auth_session_cubit.dart';
import 'package:shared_preferences/shared_preferences.dart';

final sl = GetIt.instance;

Future<void> initDependencies() async {
  // External
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton<SharedPreferences>(() => sharedPreferences);

  // Core Cubits
  sl.registerLazySingleton<ThemeCubit>(() => ThemeCubit(sl()));

  // Auth Data Sources
  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => FirebaseAuthRemoteDataSource(),
  );

  // Auth Repositories
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(sl()),
  );

  // Auth Use Cases
  sl.registerLazySingleton(() => LoginUseCase(sl()));
  sl.registerLazySingleton(() => SignUpUseCase(sl()));
  sl.registerLazySingleton(() => ResetPasswordUseCase(sl()));
  sl.registerLazySingleton(() => SignInWithGoogleUseCase(sl()));
  sl.registerLazySingleton(() => SignInWithFacebookUseCase(sl()));
  sl.registerLazySingleton(() => SignInWithMicrosoftUseCase(sl()));
  sl.registerLazySingleton(() => SignOutUseCase(sl()));

  // Auth Cubits
  sl.registerLazySingleton<AuthSessionCubit>(
    () => AuthSessionCubit(
      authRepository: sl(),
      signOutUseCase: sl(),
    ),
  );
  sl.registerFactory<AuthFormCubit>(
    () => AuthFormCubit(
      loginUseCase: sl(),
      signUpUseCase: sl(),
      resetPasswordUseCase: sl(),
      signInWithGoogleUseCase: sl(),
      signInWithFacebookUseCase: sl(),
      signInWithMicrosoftUseCase: sl(),
    ),
  );
}
