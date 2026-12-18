import 'dart:async';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nutri_mind_ai/core/usecases/usecase.dart';
import 'package:nutri_mind_ai/features/auth/domain/entities/user_entity.dart';
import 'package:nutri_mind_ai/features/auth/domain/repositories/auth_repository.dart';
import 'package:nutri_mind_ai/features/auth/domain/usecases/auth_usecases.dart';

part 'auth_session_state.dart';

class AuthSessionCubit extends Cubit<AuthSessionState> {
  final AuthRepository _authRepository;
  final SignOutUseCase _signOutUseCase;
  StreamSubscription<UserEntity?>? _authSubscription;

  AuthSessionCubit({
    required AuthRepository authRepository,
    required SignOutUseCase signOutUseCase,
  })  : _authRepository = authRepository,
        _signOutUseCase = signOutUseCase,
        super(const AuthSessionInitial());

  void checkAuthStatus() {
    final user = _authRepository.currentUser;
    if (user != null) {
      emit(AuthAuthenticated(user));
    } else {
      emit(const AuthUnauthenticated());
    }

    _authSubscription ??= _authRepository.authStateChanges.listen((user) {
      if (user != null) {
        emit(AuthAuthenticated(user));
      } else {
        emit(const AuthUnauthenticated());
      }
    });
  }

  Future<void> logOut() async {
    await _signOutUseCase(const NoParams());
  }

  @override
  Future<void> close() {
    _authSubscription?.cancel();
    return super.close();
  }
}
