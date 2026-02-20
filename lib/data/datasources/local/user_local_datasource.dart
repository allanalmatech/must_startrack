import 'package:hive/hive.dart';
import '../../../core/constants/app_constants.dart';
import '../../models/user_model.dart';

abstract class UserLocalDataSource {
  Future<UserModel?> getCachedUser();
  Future<void> cacheUser(UserModel user);
  Future<void> clearUser();
}

class UserLocalDataSourceImpl implements UserLocalDataSource {
  final Box<UserModel> _userBox;

  UserLocalDataSourceImpl(this._userBox);

  @override
  Future<UserModel?> getCachedUser() async {
    return _userBox.get(AppConstants.userBox);
  }

  @override
  Future<void> cacheUser(UserModel user) async {
    await _userBox.put(AppConstants.userBox, user);
  }

  @override
  Future<void> clearUser() async {
    await _userBox.delete(AppConstants.userBox);
  }
}
