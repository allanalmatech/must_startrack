import '../entities/user.dart';

abstract class AuthRepository {
  Future<User?> getCurrentUser();
  Future<User> signInWithEmailAndPassword(String email, String password);
  Future<User> signUpWithEmailAndPassword(
    String email,
    String password,
    String role,
  );
  Future<void> signOut();
  Future<void> sendPasswordResetEmail(String email);
  Future<bool> isEmailVerified();
  Future<void> sendVerificationEmail();
  Stream<User?> get authStateChanges;
  Future<String> getIdToken();
}
