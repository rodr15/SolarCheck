import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:solar_check/features/auth/domain/entities/user.entity.dart';
import 'package:solar_check/features/auth/domain/usecases/get_user.usecase.dart';

part 'auth.bloc.freezed.dart';
part 'auth.event.dart';
part 'auth.state.dart';

@singleton
class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final GetUserUseCase _getUserUseCase;

  AuthBloc({required GetUserUseCase getUserUseCase})
      : _getUserUseCase = getUserUseCase,
        super(const AuthState.initial()) {
    on<_Load>(_onLoad);
  }

  Future<void> _onLoad(
    _Load event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthState.loading());

    try {
      final user = await _getUserUseCase.call();

      if (user == null) {
        emit(const AuthState.empty());
        return;
      }
      emit(AuthState.success(user));
    } catch (e) {
      emit(AuthState.error(e.toString()));
    }
  }
}
