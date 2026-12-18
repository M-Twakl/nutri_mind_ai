import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nutri_mind_ai/core/error/failures.dart';
import 'package:nutri_mind_ai/features/auth/domain/entities/user_entity.dart';
import 'package:nutri_mind_ai/features/auth/domain/repositories/auth_repository.dart';
import 'package:nutri_mind_ai/features/auth/domain/usecases/auth_usecases.dart';
import 'package:nutri_mind_ai/features/auth/presentation/cubit/auth_form_cubit.dart';
import 'package:nutri_mind_ai/features/auth/presentation/cubit/auth_session_cubit.dart';

class FakeAuthRepository implements AuthRepository {
  final StreamController<UserEntity?> _controller =
      StreamController<UserEntity?>.broadcast();
  UserEntity? _currentUser;

  Either<Failure, UserEntity>? loginResult;
  Either<Failure, UserEntity>? signUpResult;
  Either<Failure, void>? resetPasswordResult;

  void setCurrentUser(UserEntity? user) {
    _currentUser = user;
    _controller.add(user);
  }

  @override
  Stream<UserEntity?> get authStateChanges => _controller.stream;

  @override
  UserEntity? get currentUser => _currentUser;

  @override
  Future<Either<Failure, UserEntity>> loginWithEmail({
    required String email,
    required String password,
  }) async {
    return loginResult ??
        const Right(UserEntity(uid: 'u1', email: 'test@example.com'));
  }

  @override
  Future<Either<Failure, UserEntity>> signUpWithEmail({
    required String fullName,
    required String email,
    required String password,
  }) async {
    return signUpResult ??
        Right(UserEntity(
          uid: 'u1',
          email: email,
          displayName: fullName,
        ));
  }

  @override
  Future<Either<Failure, void>> resetPassword(String email) async {
    return resetPasswordResult ?? const Right(null);
  }

  @override
  Future<Either<Failure, UserEntity>> signInWithGoogle() async {
    return const Right(UserEntity(uid: 'g1'));
  }

  @override
  Future<Either<Failure, UserEntity>> signInWithFacebook() async {
    return const Right(UserEntity(uid: 'f1'));
  }

  @override
  Future<Either<Failure, UserEntity>> signInWithMicrosoft() async {
    return const Right(UserEntity(uid: 'm1'));
  }

  @override
  Future<Either<Failure, void>> signOut() async {
    setCurrentUser(null);
    return const Right(null);
  }

  Future<void> dispose() => _controller.close();
}

void main() {
  late FakeAuthRepository fakeRepo;

  setUp(() {
    fakeRepo = FakeAuthRepository();
  });

  tearDown(() async {
    await fakeRepo.dispose();
  });

  group('AuthSessionCubit', () {
    test('emits AuthUnauthenticated when currentUser is null', () async {
      final cubit = AuthSessionCubit(
        authRepository: fakeRepo,
        signOutUseCase: SignOutUseCase(fakeRepo),
      );

      expect(cubit.state, const AuthSessionInitial());
      cubit.checkAuthStatus();
      expect(cubit.state, const AuthUnauthenticated());
      await cubit.close();
    });

    test('emits AuthAuthenticated when currentUser exists and updates on signOut',
        () async {
      const user = UserEntity(
        uid: 'uid-123',
        email: 'user@nutrimind.ai',
        displayName: 'Alex',
      );
      fakeRepo.setCurrentUser(user);

      final cubit = AuthSessionCubit(
        authRepository: fakeRepo,
        signOutUseCase: SignOutUseCase(fakeRepo),
      );

      cubit.checkAuthStatus();
      expect(cubit.state, const AuthAuthenticated(user));

      await cubit.logOut();
      await Future<void>.delayed(Duration.zero);
      expect(cubit.state, const AuthUnauthenticated());
      await cubit.close();
    });
  });

  group('AuthFormCubit', () {
    late AuthFormCubit formCubit;

    setUp(() {
      formCubit = AuthFormCubit(
        loginUseCase: LoginUseCase(fakeRepo),
        signUpUseCase: SignUpUseCase(fakeRepo),
        resetPasswordUseCase: ResetPasswordUseCase(fakeRepo),
        signInWithGoogleUseCase: SignInWithGoogleUseCase(fakeRepo),
        signInWithFacebookUseCase: SignInWithFacebookUseCase(fakeRepo),
        signInWithMicrosoftUseCase: SignInWithMicrosoftUseCase(fakeRepo),
      );
    });

    tearDown(() async {
      await formCubit.close();
    });

    test('emits AuthFormSuccess on successful login', () async {
      const user = UserEntity(uid: 'u1', email: 'test@example.com');
      fakeRepo.loginResult = const Right(user);

      expectLater(
        formCubit.stream,
        emitsInOrder([
          const AuthFormLoading(),
          const AuthFormSuccess(user),
        ]),
      );

      await formCubit.login(email: 'test@example.com', password: 'password123');
    });

    test('emits AuthFormFailure on failed login', () async {
      fakeRepo.loginResult = const Left(AuthFailure('Invalid email or password.'));

      expectLater(
        formCubit.stream,
        emitsInOrder([
          const AuthFormLoading(),
          const AuthFormFailure('Invalid email or password.'),
        ]),
      );

      await formCubit.login(email: 'bad@example.com', password: 'wrong');
    });

    test('emits ResetPasswordSent on successful password reset', () async {
      fakeRepo.resetPasswordResult = const Right(null);

      expectLater(
        formCubit.stream,
        emitsInOrder([
          const AuthFormLoading(),
          const ResetPasswordSent(),
        ]),
      );

      await formCubit.resetPassword('test@example.com');
    });
  });
}
