import 'package:injectable/injectable.dart';
import 'package:solar_check/features/auth/data/models/user.model.dart';
import '../../domain/entities/user.entity.dart';
import '../../domain/repositories/auth.repository.dart';

import '../datasources/local/auth.local.datasource.dart';

@Injectable(as: UserRepository)
class AuthRepositoryImpl implements UserRepository {
  final UserLocalDataSource _localDataSource;

  AuthRepositoryImpl(
    this._localDataSource,
  );

  @override
  Future<UserEntity?> getUser() async => _localDataSource.getUser()?.toEntity();

  @override
  Future<void> saveUser(UserEntity user) =>
      _localDataSource.saveUser(UserModel.fromEntity(user));
}
