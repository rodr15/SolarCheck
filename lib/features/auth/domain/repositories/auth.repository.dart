import 'package:solar_check/features/auth/domain/entities/user.entity.dart';

abstract class UserRepository {
  Future<UserEntity?> getUser();
  Future<void> saveUser(UserEntity user);
}
