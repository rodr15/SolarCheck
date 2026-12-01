part of 'register.bloc.dart';

@freezed
sealed class RegisterEvent with _$RegisterEvent {
  const factory RegisterEvent.nameChanged(String name) = _NameChanged;
  const factory RegisterEvent.emailChanged(String email) = _EmailChanged;
  const factory RegisterEvent.formSubmitted() = _FormSubmitted;
}
