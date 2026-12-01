import 'package:injectable/injectable.dart';
import '../entities/user.entity.dart';
import '../repositories/auth.repository.dart';

@injectable
class SaveUserUseCase {
  final UserRepository _repository;

  SaveUserUseCase(this._repository);

  Future<void> call(UserEntity user) async => _repository.saveUser(user);
}
