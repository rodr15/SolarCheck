import 'package:injectable/injectable.dart';
import 'package:solar_check/features/auth/domain/entities/user.entity.dart';
import 'package:solar_check/features/auth/domain/repositories/auth.repository.dart';

@injectable
class GetUserUseCase {
  final UserRepository _repository;

  GetUserUseCase(this._repository);

  Future<UserEntity?> call() async => _repository.getUser();
}
