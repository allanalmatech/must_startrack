import 'package:firebase_auth/firebase_auth.dart' as firebase_auth;
import '../../core/network/network_info.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../models/user_model.dart';
import '../datasources/local/user_local_datasource.dart';
import '../datasources/remote/user_remote_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  final UserLocalDataSource localDataSource;
  final UserRemoteDataSource? remoteDataSource;
  final firebase_auth.FirebaseAuth? firebaseAuth;
  final NetworkInfo networkInfo;

  AuthRepositoryImpl({
    required this.localDataSource,
    this.remoteDataSource,
    this.firebaseAuth,
    required this.networkInfo,
  });

  @override
  Future<User?> getCurrentUser() async {
    final cachedUser = await localDataSource.getCachedUser();
    if (cachedUser != null) return cachedUser.toEntity();
    return null;
  }

  @override
  Future<User> signInWithEmailAndPassword(String email, String password) async {
    // Mock login for development - create a demo user
    final user = UserModel(
      id: 'demo_user_${DateTime.now().millisecondsSinceEpoch}',
      email: email,
      role: 'student',
      createdAt: DateTime.now(),
      isEmailVerified: true,
    );
    await localDataSource.cacheUser(user);
    return user.toEntity();
  }

  @override
  Future<User> signUpWithEmailAndPassword(
    String email,
    String password,
    String role,
  ) async {
    // Mock signup for development
    final user = UserModel(
      id: 'demo_user_${DateTime.now().millisecondsSinceEpoch}',
      email: email,
      role: role,
      createdAt: DateTime.now(),
      isEmailVerified: true,
    );
    await localDataSource.cacheUser(user);
    return user.toEntity();
  }

  @override
  Future<void> signOut() async {
    await localDataSource.clearUser();
  }

  @override
  Future<void> sendPasswordResetEmail(String email) async {
    // Mock - no-op for development
  }

  @override
  Future<bool> isEmailVerified() async {
    return true;
  }

  @override
  Future<void> sendVerificationEmail() async {
    // Mock - no-op for development
  }

  @override
  Stream<User?> get authStateChanges {
    return Stream.value(null);
  }

  @override
  Future<String> getIdToken() async {
    return 'demo_token';
  }
}
