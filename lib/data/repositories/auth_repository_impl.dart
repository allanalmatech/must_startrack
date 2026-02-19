import 'package:firebase_auth/firebase_auth.dart' as firebase_auth;
import '../../core/network/network_info.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../data/models/user_model.dart';
import '../../data/datasources/local/user_local_datasource.dart';
import '../../data/datasources/remote/user_remote_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  final UserLocalDataSource localDataSource;
  final UserRemoteDataSource remoteDataSource;
  final firebase_auth.FirebaseAuth firebaseAuth;
  final NetworkInfo networkInfo;

  AuthRepositoryImpl({
    required this.localDataSource,
    required this.remoteDataSource,
    required this.firebaseAuth,
    required this.networkInfo,
  });

  @override
  Future<User?> getCurrentUser() async {
    final cachedUser = await localDataSource.getCachedUser();
    if (cachedUser != null) return cachedUser.toEntity();

    final isConnected = await networkInfo.isConnected;
    if (!isConnected) return null;

    final firebaseUser = firebaseAuth.currentUser;
    if (firebaseUser == null) return null;

    final user = await remoteDataSource.getUser(firebaseUser.uid);
    if (user != null) {
      await localDataSource.cacheUser(user);
      return user.toEntity();
    }
    return null;
  }

  @override
  Future<User> signInWithEmailAndPassword(String email, String password) async {
    final credential = await firebaseAuth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );

    final user = await remoteDataSource.getUser(credential.user!.uid);
    if (user == null) {
      throw Exception('User data not found');
    }

    await localDataSource.cacheUser(user);
    return user.toEntity();
  }

  @override
  Future<User> signUpWithEmailAndPassword(
    String email,
    String password,
    String role,
  ) async {
    final credential = await firebaseAuth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    final user = UserModel(
      id: credential.user!.uid,
      email: email,
      role: role,
      createdAt: DateTime.now(),
      isEmailVerified: credential.user!.emailVerified,
    );

    await remoteDataSource.createUser(user);
    await localDataSource.cacheUser(user);
    return user.toEntity();
  }

  @override
  Future<void> signOut() async {
    await firebaseAuth.signOut();
    await localDataSource.clearUser();
  }

  @override
  Future<void> sendPasswordResetEmail(String email) async {
    await firebaseAuth.sendPasswordResetEmail(email: email);
  }

  @override
  Future<bool> isEmailVerified() async {
    return firebaseAuth.currentUser?.emailVerified ?? false;
  }

  @override
  Future<void> sendVerificationEmail() async {
    await firebaseAuth.currentUser?.sendEmailVerification();
  }

  @override
  Stream<User?> get authStateChanges {
    return firebaseAuth.authStateChanges().asyncMap((firebaseUser) async {
      if (firebaseUser == null) return null;
      final user = await remoteDataSource.getUser(firebaseUser.uid);
      if (user != null) {
        await localDataSource.cacheUser(user);
        return user.toEntity();
      }
      return null;
    });
  }

  @override
  Future<String> getIdToken() async {
    return firebaseAuth.currentUser!.getIdToken() ?? '';
  }
}
