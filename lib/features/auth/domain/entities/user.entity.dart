import 'package:freezed_annotation/freezed_annotation.dart';

part 'user.entity.freezed.dart';

@freezed
abstract class UserEntity with _$UserEntity {
  const factory UserEntity({
    required String name,
    required String email,
  }) = _UserEntity;
}
