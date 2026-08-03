import 'package:firebase_auth/firebase_auth.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:nutri_mind_ai/core/helpers/cache_helper.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(AuthInitial());

  TextEditingController emailControl = TextEditingController();
  TextEditingController passwordControl = TextEditingController();
  TextEditingController confirmPassword = TextEditingController();

  final fireAuth = FirebaseAuth.instance;

  bool isRememberMe = false;

  void toggleRememberMe(bool value) {
    isRememberMe = value;
  }

  Future<void> checkAuthStatus() async {
    final token = await CacheHelper.getToken();
    final currentUser = fireAuth.currentUser;

    if (token != null || currentUser != null) {
      emit(Authenticated(token ?? currentUser!.uid));
    } else {
      emit(Unauthenticated());
    }
  }

  Future<void> signUp() async {
    if (passwordControl.text != confirmPassword.text) {
      emit(SignupFailure("Passwords do not match!"));
      return;
    }

    try {
      emit(SignupLoading());

      final credential = await fireAuth.createUserWithEmailAndPassword(
        email: emailControl.text.trim(),
        password: passwordControl.text,
      );

      if (credential.user != null) {
        await CacheHelper.saveToken(credential.user!.uid);
      }

      emit(SignupSuccess());
    } on FirebaseAuthException catch (e) {
      emit(SignupFailure(e.message ?? "Login failed. Something Went Wrong"));
    } catch (e) {
      emit(SignupFailure(e.toString()));
    }
  }

  Future<void> login() async {
    try {
      emit(LoginLoading());

      final credential = await fireAuth.signInWithEmailAndPassword(
        email: emailControl.text,
        password: passwordControl.text,
      );

      if (isRememberMe && credential.user != null) {
        await CacheHelper.saveToken(credential.user!.uid);
      }

      emit(LoginSuccess());
    } on FirebaseAuthException {
      emit(LoginFailure("Something went wrong"));
    } catch (e) {
      emit(LoginFailure(e.toString()));
    }
  }

  Future<void> resetPassword(String emailAddress) async {
    try {
      emit(ResetPasswordLoading());
      await fireAuth.sendPasswordResetEmail(email: emailAddress);
      emit(ResetPasswordSuccess());
    } on FirebaseAuthException catch (e) {
      emit(ResetPasswordFailure(e.message ?? "Failed to send reset email"));
    } catch (e) {
      emit(ResetPasswordFailure(e.toString()));
    }
  }

  Future<void> signInWithGoogle() async {

    try{
      emit(LoginLoading());
      final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();

      if(googleUser==null){
        emit(LoginFailure('Login Canceled by user'));
        return;
      }

      final GoogleSignInAuthentication googleAuth = await googleUser.authentication;

      final OAuthCredential credential = GoogleAuthProvider.credential(
          accessToken: googleAuth.accessToken,
          idToken: googleAuth.idToken
      );

      final UserCredential userCredential =await fireAuth.signInWithCredential(credential);

      if (userCredential.user !=null){
        await CacheHelper.saveToken(userCredential.user!.uid);
      }

      emit(LoginSuccess());
    }on FirebaseAuthException catch (e){
      emit(LoginFailure(e.message ?? "Authentication failed"));
    }catch (e){
      emit(LoginFailure(e.toString()));
    }
  }

  Future<void> signInWithFacebook() async {

    try{
      emit(LoginLoading());

      final LoginResult result = await FacebookAuth.instance.login();

      if (result.status == LoginStatus.success){
        final AccessToken accessToken = result.accessToken!;

        final OAuthCredential credential = FacebookAuthProvider.credential(accessToken.tokenString);

        final UserCredential userCredential = await fireAuth.signInWithCredential(credential);

        if (userCredential.user != null){
          await CacheHelper.saveToken(userCredential.user!.uid);
        }

        emit(LoginSuccess());
      }else if (result.status == LoginStatus.cancelled) {
        emit(LoginFailure('Login Canceled by user'));
      }else {
        emit(LoginFailure(result.message ?? "Authentication failed"));
      }

    }on FirebaseAuthException catch (e) {
      emit(LoginFailure(e.message ?? "Firebase Authentication failed"));
    }catch (e) {
      emit(LoginFailure(e.toString()));
    }

  }

  Future<void> signInWithMicrosoft() async {

    try{
      emit(LoginLoading());

      final microsoftProvider = OAuthProvider('microsoft.com');

      microsoftProvider.addScope('mail.read');
      microsoftProvider.addScope('user.read');

      microsoftProvider.setCustomParameters({'prompt': 'select_account',});

      final UserCredential userCredential = await fireAuth.signInWithProvider(microsoftProvider);

      if (userCredential.user != null){
        await CacheHelper.saveToken(userCredential.user!.uid);
      }
      emit(LoginSuccess());
    }on FirebaseAuthException catch (e) {
      emit(LoginFailure(e.message ?? "Microsoft Authentication failed"));
    } catch (e) {
      emit(LoginFailure(e.toString()));
    }

  }

  Future<void> logOut() async {
    await CacheHelper.deleteToken();
    await fireAuth.signOut();
    emit(Unauthenticated());
  }
}