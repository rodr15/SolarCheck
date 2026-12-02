part of 'projects.bloc.dart';

@freezed
sealed class ProjectsEvent with _$ProjectsEvent {
  const factory ProjectsEvent.load() = _Load;
}
