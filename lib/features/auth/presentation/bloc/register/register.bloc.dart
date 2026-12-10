import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:formz/formz.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:solar_check/features/auth/domain/entities/user.entity.dart';
import 'package:solar_check/features/auth/domain/usecases/save_user.usecase.dart';
import 'package:solar_check/features/auth/presentation/inputs/inputs.dart';

part 'register.bloc.freezed.dart';
part 'register.event.dart';
part 'register.state.dart';

@injectable
class RegisterBloc extends Bloc<RegisterEvent, RegisterState> {
  final SaveUserUseCase _saveUserUseCase;

  RegisterBloc({required SaveUserUseCase saveRegisterUseCase})
      : _saveUserUseCase = saveRegisterUseCase,
        super(const RegisterState()) {
    on<_NameChanged>(_onNameChanged);
    on<_EmailChanged>(_onEmailChanged);
    on<_FormSubmitted>(_onFormSubmitted);
  }

  void _onNameChanged(_NameChanged event, Emitter<RegisterState> emit) {
    final name = NameInput.dirty(event.name);
    emit(state.copyWith(name: name));
  }

  void _onEmailChanged(_EmailChanged event, Emitter<RegisterState> emit) {
    final email = EmailInput.dirty(event.email);
    emit(state.copyWith(email: email));
  }

  void _onFormSubmitted(
    RegisterEvent event,
    Emitter<RegisterState> emit,
  ) {
    emit(state.copyWith(status: FormzSubmissionStatus.inProgress));
    final isValid = Formz.validate([state.name, state.email]);
    if (!isValid) {
      emit(state.copyWith(status: FormzSubmissionStatus.failure));
      return;
    }
    try {
      final UserEntity entity =
          UserEntity(name: state.name.value, email: state.email.value);
      _saveUserUseCase.call(entity);

      emit(state.copyWith(status: FormzSubmissionStatus.success));
    } catch (_) {
      emit(state.copyWith(status: FormzSubmissionStatus.failure));
    }
  }
}
