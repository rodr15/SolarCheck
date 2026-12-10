import 'package:hive_ce/hive.dart';
import 'package:injectable/injectable.dart';
import 'package:solar_check/core/errors/errors.dart';
import 'package:solar_check/features/auth/data/models/user.model.dart';

@LazySingleton()
class UserLocalDataSource {
  UserLocalDataSource(this._userBox);

  static const String _userKey = 'current_user';

  final Box<UserModel> _userBox;

  UserModel? getUser() => _userBox.get(_userKey);

  bool hasValidUser() {
    final user = getUser();
    if (user == null) return false;
    return user.name.trim().isNotEmpty && user.email.trim().isNotEmpty;
  }

  Future<void> saveUser(UserModel user) async {
    final cleanName = user.name.trim();
    final cleanEmail = user.email.trim();

    if (cleanName.isEmpty || cleanEmail.isEmpty) {
      throw const AppException(AppErrorCode.userNotFound);
    }

    await _userBox.put(
      _userKey,
      user.copyWith(
        name: cleanName,
        email: cleanEmail,
      ),
    );
  }

  Future<void> clearUser() => _userBox.delete(_userKey);

  Stream<UserModel?> watchUser() {
    return _userBox.watch(key: _userKey).map((_) => getUser());
  }
}
