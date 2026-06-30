import 'dart:developer';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:library_management/model/auth_model.dart';

class AuthServices {
  Future<UserCredential?> registerUser(AuthModel model) async {
    try {
      final cred = await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: model.email.toString(),
        password: model.password.toString(),
      );
      return cred;
    } on FirebaseAuthException catch (e) {
      log(e.message.toString());
    } catch (e) {
      log(e.toString());
    }
    return null;
  }

  Future<UserCredential?> loginUser(AuthModel model) async {
    try {
      final cred = await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: model.email,
        password: model.password,
      );
      return cred;
    } catch (e) {
      log(e.toString());
    }
    return null;
  }
}
