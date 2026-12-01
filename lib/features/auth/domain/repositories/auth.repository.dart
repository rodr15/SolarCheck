import '../entities/user.entity.dart';

abstract class UserRepository {
  Future<UserEntity?> getUser();
  Future<void> saveUser(UserEntity user);
}
