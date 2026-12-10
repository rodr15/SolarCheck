part of 'register.bloc.dart';

@freezed
sealed class RegisterState with _$RegisterState, FormzMixin {
  const RegisterState._();

  const factory RegisterState({
    @Default(NameInput.pure()) NameInput name,
    @Default(EmailInput.pure()) EmailInput email,
    @Default(FormzSubmissionStatus.initial) FormzSubmissionStatus status,
  }) = _RegisterFormState;

  @override
  List<FormzInput<dynamic, dynamic>> get inputs => [name, email];
}
