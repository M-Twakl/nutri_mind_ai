part of 'auth_cubit.dart';

@immutable
sealed class AuthState extends Equatable {
  const AuthState();

  @override
  List<Object?> get props => [];
}

final class AuthInitial extends AuthState {}

final class SignupInitial extends AuthState {}
final class SignupLoading extends AuthState {}
final class SignupSuccess extends AuthState {}
final class SignupFailure extends AuthState {
  final String msg;
  const SignupFailure(this.msg);

  @override
  List<Object?> get props => [msg];
}

final class LoginInitial extends AuthState {}
final class LoginLoading extends AuthState {}
final class LoginSuccess extends AuthState {}
final class LoginFailure extends AuthState {
  final String msg;
  const LoginFailure(this.msg);

  @override
  List<Object?> get props => [msg];
}

final class ResetPasswordInitial extends AuthState {}
final class ResetPasswordLoading extends AuthState {}
final class ResetPasswordSuccess extends AuthState {}
final class ResetPasswordFailure extends AuthState {
  final String msg;
  const ResetPasswordFailure(this.msg);

  @override
  List<Object?> get props => [msg];
}


final class Authenticated extends AuthState {
  final String uid;
  const Authenticated(this.uid);

  @override
  List<Object?> get props => [uid];
}

final class Unauthenticated extends AuthState {}