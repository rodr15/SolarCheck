part of 'projects.bloc.dart';

@freezed
sealed class ProjectsEvent with _$ProjectsEvent {
  const factory ProjectsEvent.load() = _Load;
  const factory ProjectsEvent.share(ProjectEntity project) = _Share;
  const factory ProjectsEvent.download(ProjectEntity project) = _Download;
}
