part of 'create_project.bloc.dart';

@freezed
sealed class CreateProjectEvent with _$CreateProjectEvent {
  const factory CreateProjectEvent.nameChanged(String name) = _NameChanged;
  const factory CreateProjectEvent.typeChanged(ProjectType type) = _TypeChanged;
  const factory CreateProjectEvent.formSubmitted() = _FormSubmitted;
}
