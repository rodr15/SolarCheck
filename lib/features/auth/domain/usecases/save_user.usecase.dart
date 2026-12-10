import 'package:injectable/injectable.dart';
import 'package:solar_check/features/auth/domain/entities/user.entity.dart';
import 'package:solar_check/features/auth/domain/repositories/auth.repository.dart';

@injectable
class SaveUserUseCase {
  final UserRepository _repository;

  SaveUserUseCase(this._repository);

  Future<void> call(UserEntity user) async => _repository.saveUser(user);
}
