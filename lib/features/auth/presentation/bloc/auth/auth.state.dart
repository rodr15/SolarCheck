part of 'auth.bloc.dart';

@freezed
sealed class AuthState with _$AuthState {
  const factory AuthState.initial() = AuthInitial;
  const factory AuthState.loading() = AuthLoading;
  const factory AuthState.empty() = AuthEmpty;
  const factory AuthState.error(String message) = AuthError;
  const factory AuthState.success(UserEntity user) = AuthSuccess;
}
