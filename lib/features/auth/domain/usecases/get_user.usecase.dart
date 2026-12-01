import 'package:injectable/injectable.dart';
import '../entities/user.entity.dart';
import '../repositories/auth.repository.dart';

@injectable
class GetUserUseCase {
  final UserRepository _repository;

  GetUserUseCase(this._repository);

  Future<UserEntity?> call() async => _repository.getUser();
}
