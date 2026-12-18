import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:nutri_mind_ai/core/localization/app_strings.dart';
import 'package:nutri_mind_ai/features/auth/domain/entities/user_entity.dart';

class AuthException implements Exception {
  final String message;

  const AuthException(this.message);
}

abstract class AuthRemoteDataSource {
  Stream<UserEntity?> get authStateChanges;

  UserEntity? get currentUser;

  Future<UserEntity> loginWithEmail({
    required String email,
    required String password,
  });

  Future<UserEntity> signUpWithEmail({
    required String fullName,
    required String email,
    required String password,
  });

  Future<void> resetPassword(String email);

  Future<UserEntity> signInWithGoogle();

  Future<UserEntity> signInWithFacebook();

  Future<UserEntity> signInWithMicrosoft();

  Future<void> signOut();
}

class FirebaseAuthRemoteDataSource implements AuthRemoteDataSource {
  final FirebaseAuth _firebaseAuth;
  final GoogleSignIn _googleSignIn;
  final FacebookAuth _facebookAuth;

  FirebaseAuthRemoteDataSource({
    FirebaseAuth? firebaseAuth,
    GoogleSignIn? googleSignIn,
    FacebookAuth? facebookAuth,
  })  : _firebaseAuth = firebaseAuth ?? FirebaseAuth.instance,
        _googleSignIn = googleSignIn ?? GoogleSignIn(),
        _facebookAuth = facebookAuth ?? FacebookAuth.instance;

  UserEntity? _mapUser(User? user) {
    if (user == null) return null;
    return UserEntity(
      uid: user.uid,
      email: user.email,
      displayName: user.displayName,
      photoUrl: user.photoURL,
    );
  }

  String _mapFirebaseError(FirebaseAuthException e) {
    switch (e.code) {
      case 'invalid-credential':
      case 'wrong-password':
      case 'user-not-found':
      case 'invalid-email':
        return AppStrings.authInvalidCredentials;
      case 'user-disabled':
        return AppStrings.authUserDisabled;
      case 'email-already-in-use':
        return AppStrings.authEmailInUse;
      case 'weak-password':
        return AppStrings.authWeakPassword;
      case 'too-many-requests':
        return AppStrings.authTooManyRequests;
      case 'network-request-failed':
        return AppStrings.authNetworkError;
      default:
        return e.message ?? AppStrings.authGenericError;
    }
  }

  @override
  Stream<UserEntity?> get authStateChanges =>
      _firebaseAuth.authStateChanges().map(_mapUser);

  @override
  UserEntity? get currentUser => _mapUser(_firebaseAuth.currentUser);

  @override
  Future<UserEntity> loginWithEmail({
    required String email,
    required String password,
  }) async {
    try {
      final credential = await _firebaseAuth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      final user = _mapUser(credential.user);
      if (user == null) {
        throw const AuthException(AppStrings.authGenericError);
      }
      return user;
    } on FirebaseAuthException catch (e) {
      throw AuthException(_mapFirebaseError(e));
    }
  }

  @override
  Future<UserEntity> signUpWithEmail({
    required String fullName,
    required String email,
    required String password,
  }) async {
    try {
      final credential = await _firebaseAuth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      final firebaseUser = credential.user;
      if (firebaseUser == null) {
        throw const AuthException(AppStrings.authGenericError);
      }
      final trimmedName = fullName.trim();
      if (trimmedName.isNotEmpty) {
        await firebaseUser.updateDisplayName(trimmedName);
        await firebaseUser.reload();
      }
      return _mapUser(_firebaseAuth.currentUser) ??
          UserEntity(
            uid: firebaseUser.uid,
            email: firebaseUser.email,
            displayName: trimmedName,
            photoUrl: firebaseUser.photoURL,
          );
    } on FirebaseAuthException catch (e) {
      throw AuthException(_mapFirebaseError(e));
    }
  }

  @override
  Future<void> resetPassword(String email) async {
    try {
      await _firebaseAuth.sendPasswordResetEmail(email: email.trim());
    } on FirebaseAuthException catch (e) {
      throw AuthException(
        e.message ?? AppStrings.resetPasswordFailed,
      );
    }
  }

  @override
  Future<UserEntity> signInWithGoogle() async {
    try {
      final googleUser = await _googleSignIn.signIn();
      if (googleUser == null) {
        throw const AuthException(AppStrings.authCanceled);
      }
      final googleAuth = await googleUser.authentication;
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );
      final userCredential = await _firebaseAuth.signInWithCredential(credential);
      final user = _mapUser(userCredential.user);
      if (user == null) {
        throw const AuthException(AppStrings.authGenericError);
      }
      return user;
    } on FirebaseAuthException catch (e) {
      throw AuthException(_mapFirebaseError(e));
    }
  }

  @override
  Future<UserEntity> signInWithFacebook() async {
    try {
      final result = await _facebookAuth.login();
      if (result.status == LoginStatus.success) {
        final accessToken = result.accessToken!;
        final credential = FacebookAuthProvider.credential(
          accessToken.tokenString,
        );
        final userCredential =
            await _firebaseAuth.signInWithCredential(credential);
        final user = _mapUser(userCredential.user);
        if (user == null) {
          throw const AuthException(AppStrings.authGenericError);
        }
        return user;
      } else if (result.status == LoginStatus.cancelled) {
        throw const AuthException(AppStrings.authCanceled);
      } else {
        throw AuthException(result.message ?? AppStrings.authGenericError);
      }
    } on FirebaseAuthException catch (e) {
      throw AuthException(_mapFirebaseError(e));
    }
  }

  @override
  Future<UserEntity> signInWithMicrosoft() async {
    try {
      final microsoftProvider = OAuthProvider('microsoft.com')
        ..addScope('mail.read')
        ..addScope('user.read')
        ..setCustomParameters({'prompt': 'select_account'});

      final userCredential =
          await _firebaseAuth.signInWithProvider(microsoftProvider);
      final user = _mapUser(userCredential.user);
      if (user == null) {
        throw const AuthException(AppStrings.authGenericError);
      }
      return user;
    } on FirebaseAuthException catch (e) {
      throw AuthException(_mapFirebaseError(e));
    }
  }

  @override
  Future<void> signOut() async {
    await _firebaseAuth.signOut();
  }
}
