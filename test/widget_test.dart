import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nutri_mind_ai/core/error/failures.dart';
import 'package:nutri_mind_ai/core/localization/app_strings.dart';
import 'package:nutri_mind_ai/features/auth/domain/entities/user_entity.dart';
import 'package:nutri_mind_ai/features/auth/domain/repositories/auth_repository.dart';
import 'package:nutri_mind_ai/features/auth/domain/usecases/auth_usecases.dart';
import 'package:nutri_mind_ai/features/auth/login/login_form_field.dart';
import 'package:nutri_mind_ai/features/auth/presentation/cubit/auth_form_cubit.dart';
import 'package:nutri_mind_ai/features/home_nav/screens/home/progress_card.dart';
import 'package:nutri_mind_ai/features/nutrition/domain/entities/nutrition_entities.dart';

class _StubAuthRepository implements AuthRepository {
  @override
  Stream<UserEntity?> get authStateChanges => const Stream.empty();

  @override
  UserEntity? get currentUser => null;

  @override
  Future<Either<Failure, UserEntity>> loginWithEmail({
    required String email,
    required String password,
  }) async =>
      const Right(UserEntity(uid: '1'));

  @override
  Future<Either<Failure, void>> resetPassword(String email) async =>
      const Right(null);

  @override
  Future<Either<Failure, UserEntity>> signInWithFacebook() async =>
      const Right(UserEntity(uid: '1'));

  @override
  Future<Either<Failure, UserEntity>> signInWithGoogle() async =>
      const Right(UserEntity(uid: '1'));

  @override
  Future<Either<Failure, UserEntity>> signInWithMicrosoft() async =>
      const Right(UserEntity(uid: '1'));

  @override
  Future<Either<Failure, void>> signOut() async => const Right(null);

  @override
  Future<Either<Failure, UserEntity>> signUpWithEmail({
    required String fullName,
    required String email,
    required String password,
  }) async =>
      const Right(UserEntity(uid: '1'));
}

void main() {
  testWidgets(
      'LoginFormField omits Remember Me and opens Forgot Password dialog',
      (WidgetTester tester) async {
    final repo = _StubAuthRepository();
    final formCubit = AuthFormCubit(
      loginUseCase: LoginUseCase(repo),
      signUpUseCase: SignUpUseCase(repo),
      resetPasswordUseCase: ResetPasswordUseCase(repo),
      signInWithGoogleUseCase: SignInWithGoogleUseCase(repo),
      signInWithFacebookUseCase: SignInWithFacebookUseCase(repo),
      signInWithMicrosoftUseCase: SignInWithMicrosoftUseCase(repo),
    );

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SingleChildScrollView(
            child: BlocProvider.value(
              value: formCubit,
              child: const LoginFormField(isLoading: false),
            ),
          ),
        ),
      ),
    );

    expect(find.text('Remember me'), findsNothing);
    expect(find.text(AppStrings.forgotPassword), findsOneWidget);

    await tester.tap(find.text(AppStrings.forgotPassword));
    await tester.pumpAndSettle();

    expect(find.text(AppStrings.resetPasswordTitle), findsOneWidget);
    expect(find.text(AppStrings.sendResetLink), findsOneWidget);

    await formCubit.close();
  });

  testWidgets('ProgressCard renders dynamic consumed calories and macros',
      (WidgetTester tester) async {
    const dailyLog = DailyNutritionLog(
      dateKey: '2026-12-19',
      targets: NutritionTargets(
        dailyCalories: 2000,
        proteinG: 140,
        carbsG: 200,
        fatG: 65,
      ),
      consumedCalories: 850,
      consumedProteinG: 62,
      consumedCarbsG: 90,
      consumedFatG: 24,
    );

    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: SingleChildScrollView(
            child: ProgressCard(dailyLog: dailyLog),
          ),
        ),
      ),
    );

    expect(find.text('850'), findsOneWidget);
    expect(find.text('/ 2000 kcal'), findsOneWidget);
    expect(find.text('62g / 140g'), findsOneWidget);
    expect(find.text('90g / 200g'), findsOneWidget);
    expect(find.text('24g / 65g'), findsOneWidget);
  });
}
