import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:solar_check/features/auth/domain/entities/user.entity.dart';

part 'user.model.freezed.dart';
part 'user.model.g.dart';

@freezed
abstract class UserModel with _$UserModel {
  const UserModel._();

  const factory UserModel({
    required String name,
    required String email,
  }) = _UserModel;

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);

  UserEntity toEntity() => UserEntity(
        name: name,
        email: email,
      );

  factory UserModel.fromEntity(UserEntity entity) => UserModel(
        name: entity.name,
        email: entity.email,
      );
}
