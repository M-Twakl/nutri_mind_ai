part of 'auth_form_cubit.dart';

sealed class AuthFormState extends Equatable {
  const AuthFormState();

  @override
  List<Object?> get props => [];
}

final class AuthFormInitial extends AuthFormState {
  const AuthFormInitial();
}

final class AuthFormLoading extends AuthFormState {
  const AuthFormLoading();
}

final class AuthFormSuccess extends AuthFormState {
  final UserEntity user;

  const AuthFormSuccess(this.user);

  @override
  List<Object?> get props => [user];
}

final class ResetPasswordSent extends AuthFormState {
  const ResetPasswordSent();
}

final class AuthFormFailure extends AuthFormState {
  final String message;

  const AuthFormFailure(this.message);

  @override
  List<Object?> get props => [message];
}
