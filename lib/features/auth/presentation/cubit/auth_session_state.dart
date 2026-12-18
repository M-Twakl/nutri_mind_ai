part of 'auth_session_cubit.dart';

sealed class AuthSessionState extends Equatable {
  const AuthSessionState();

  @override
  List<Object?> get props => [];
}

final class AuthSessionInitial extends AuthSessionState {
  const AuthSessionInitial();
}

final class AuthAuthenticated extends AuthSessionState {
  final UserEntity user;

  const AuthAuthenticated(this.user);

  @override
  List<Object?> get props => [user];
}

final class AuthUnauthenticated extends AuthSessionState {
  const AuthUnauthenticated();
}
