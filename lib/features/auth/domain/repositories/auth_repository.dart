import 'package:dartz/dartz.dart';
import 'package:nutri_mind_ai/core/error/failures.dart';
import 'package:nutri_mind_ai/features/auth/domain/entities/user_entity.dart';

abstract class AuthRepository {
  Stream<UserEntity?> get authStateChanges;

  UserEntity? get currentUser;

  Future<Either<Failure, UserEntity>> loginWithEmail({
    required String email,
    required String password,
  });

  Future<Either<Failure, UserEntity>> signUpWithEmail({
    required String fullName,
    required String email,
    required String password,
  });

  Future<Either<Failure, void>> resetPassword(String email);

  Future<Either<Failure, UserEntity>> signInWithGoogle();

  Future<Either<Failure, UserEntity>> signInWithFacebook();

  Future<Either<Failure, UserEntity>> signInWithMicrosoft();

  Future<Either<Failure, void>> signOut();
}
