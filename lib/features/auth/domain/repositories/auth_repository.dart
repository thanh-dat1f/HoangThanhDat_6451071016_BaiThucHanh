import 'package:firebase_auth/firebase_auth.dart';

abstract class AuthRepository {
  Future<User?> signUpWithEmailPassword({
    required String name,
    required String email,
    required String password,
  });

  Future<User?> signInWithEmailPassword({
    required String email,
    required String password,
  });

  Future<User?> signInWithGoogle();

  Future<void> sendPasswordResetEmail({required String email});

  Future<void> signOut();

  Stream<User?> get userStream;

  User? get currentUser;
}
