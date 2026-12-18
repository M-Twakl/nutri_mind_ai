import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nutri_mind_ai/core/usecases/usecase.dart';
import 'package:nutri_mind_ai/features/auth/domain/entities/user_entity.dart';
import 'package:nutri_mind_ai/features/auth/domain/usecases/auth_usecases.dart';

part 'auth_form_state.dart';

class AuthFormCubit extends Cubit<AuthFormState> {
  final LoginUseCase _loginUseCase;
  final SignUpUseCase _signUpUseCase;
  final ResetPasswordUseCase _resetPasswordUseCase;
  final SignInWithGoogleUseCase _signInWithGoogleUseCase;
  final SignInWithFacebookUseCase _signInWithFacebookUseCase;
  final SignInWithMicrosoftUseCase _signInWithMicrosoftUseCase;

  AuthFormCubit({
    required LoginUseCase loginUseCase,
    required SignUpUseCase signUpUseCase,
    required ResetPasswordUseCase resetPasswordUseCase,
    required SignInWithGoogleUseCase signInWithGoogleUseCase,
    required SignInWithFacebookUseCase signInWithFacebookUseCase,
    required SignInWithMicrosoftUseCase signInWithMicrosoftUseCase,
  })  : _loginUseCase = loginUseCase,
        _signUpUseCase = signUpUseCase,
        _resetPasswordUseCase = resetPasswordUseCase,
        _signInWithGoogleUseCase = signInWithGoogleUseCase,
        _signInWithFacebookUseCase = signInWithFacebookUseCase,
        _signInWithMicrosoftUseCase = signInWithMicrosoftUseCase,
        super(const AuthFormInitial());

  Future<void> login({
    required String email,
    required String password,
  }) async {
    emit(const AuthFormLoading());
    final result = await _loginUseCase(
      LoginParams(email: email, password: password),
    );
    result.fold(
      (failure) => emit(AuthFormFailure(failure.message)),
      (user) => emit(AuthFormSuccess(user)),
    );
  }

  Future<void> signUp({
    required String fullName,
    required String email,
    required String password,
  }) async {
    emit(const AuthFormLoading());
    final result = await _signUpUseCase(
      SignUpParams(fullName: fullName, email: email, password: password),
    );
    result.fold(
      (failure) => emit(AuthFormFailure(failure.message)),
      (user) => emit(AuthFormSuccess(user)),
    );
  }

  Future<void> resetPassword(String email) async {
    emit(const AuthFormLoading());
    final result = await _resetPasswordUseCase(email);
    result.fold(
      (failure) => emit(AuthFormFailure(failure.message)),
      (_) => emit(const ResetPasswordSent()),
    );
  }

  Future<void> signInWithGoogle() async {
    emit(const AuthFormLoading());
    final result = await _signInWithGoogleUseCase(const NoParams());
    result.fold(
      (failure) => emit(AuthFormFailure(failure.message)),
      (user) => emit(AuthFormSuccess(user)),
    );
  }

  Future<void> signInWithFacebook() async {
    emit(const AuthFormLoading());
    final result = await _signInWithFacebookUseCase(const NoParams());
    result.fold(
      (failure) => emit(AuthFormFailure(failure.message)),
      (user) => emit(AuthFormSuccess(user)),
    );
  }

  Future<void> signInWithMicrosoft() async {
    emit(const AuthFormLoading());
    final result = await _signInWithMicrosoftUseCase(const NoParams());
    result.fold(
      (failure) => emit(AuthFormFailure(failure.message)),
      (user) => emit(AuthFormSuccess(user)),
    );
  }
}
