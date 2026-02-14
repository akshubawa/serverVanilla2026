import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:servervanilla2026/data/firebase/main/firebase_auth.dart';
import 'package:servervanilla2026/data/sharedprefs/shared_auth.dart';
import 'package:servervanilla2026/domain/models/main/auth/auth_model.dart';

part 'auth_provider.g.dart';

@riverpod
Future<void> loginUser(LoginUserRef ref, {required Auth userInfo}) async {
  try {
    await FirebaseAuthentication.logIn(
      email: userInfo.email,
      password: userInfo.password,
    );
    await ref.read(saveUserProvider(userInfo.email).future);
  } catch (e) {
    await ref.read(saveUserProvider("Failure").future);

    if (kDebugMode) {
      print(e);
    }
    return Future.error(" Error auth: ${e.toString()}");
  }
}

@riverpod
Future<void> signUpUser(SignUpUserRef ref, {required Auth userInfo}) async {
  try {
    await FirebaseAuthentication.signUp(
      email: userInfo.email,
      password: userInfo.password,
    );
  } catch (e) {
    return Future.error(e.toString());
  }
}

@riverpod
Future<User?> googleSignIn(GoogleSignInRef ref) async {
  try {
    final user = await FirebaseAuthentication.googleSignIn();
    return user;
  } catch (e) {
    return Future.error(e.toString());
  }
}

@riverpod
Future<User> signUpAnonymously(SignUpAnonymouslyRef ref) async {
  try {
    return await FirebaseAuthentication.signInAnnoymously();
  } catch (e) {
    return Future.error(e.toString());
  }
}

@riverpod
Future<void> signOut(SignOutRef ref) async {
  try {
    return await FirebaseAuthentication.signOut();
  } catch (e) {
    return Future.error(e.toString());
  }
}
