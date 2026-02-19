import 'package:cloud_firestore/cloud_firestore.dart';
import '../../core/constants/app_constants.dart';
import '../models/user_model.dart';

abstract class UserRemoteDataSource {
  Future<UserModel?> getUser(String userId);
  Future<UserModel> createUser(UserModel user);
  Future<UserModel> updateUser(UserModel user);
  Future<void> deleteUser(String userId);
  Future<UserModel?> getUserByEmail(String email);
}

class UserRemoteDataSourceImpl implements UserRemoteDataSource {
  final FirebaseFirestore _firestore;

  UserRemoteDataSourceImpl(this._firestore);

  CollectionReference get _usersCollection =>
      _firestore.collection(AppConstants.usersCollection);

  @override
  Future<UserModel?> getUser(String userId) async {
    final doc = await _usersCollection.doc(userId).get();
    if (!doc.exists) return null;
    return UserModel.fromJson(doc.data() as Map<String, dynamic>);
  }

  @override
  Future<UserModel> createUser(UserModel user) async {
    await _usersCollection.doc(user.id).set(user.toJson());
    return user;
  }

  @override
  Future<UserModel> updateUser(UserModel user) async {
    await _usersCollection.doc(user.id).update(user.toJson());
    return user;
  }

  @override
  Future<void> deleteUser(String userId) async {
    await _usersCollection.doc(userId).delete();
  }

  @override
  Future<UserModel?> getUserByEmail(String email) async {
    final querySnapshot = await _usersCollection
        .where('email', isEqualTo: email)
        .limit(1)
        .get();
    if (querySnapshot.docs.isEmpty) return null;
    return UserModel.fromJson(
      querySnapshot.docs.first.data() as Map<String, dynamic>,
    );
  }
}
