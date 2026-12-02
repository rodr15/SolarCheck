part of 'projects.bloc.dart';

@freezed
sealed class ProjectsState with _$ProjectsState {
  const factory ProjectsState.initial() = ProjectsInitial;
  const factory ProjectsState.loading() = ProjectsLoading;
  const factory ProjectsState.empty() = ProjectsEmpty;
  const factory ProjectsState.error(String message) = ProjectsError;
  const factory ProjectsState.success(List<ProjectListItem> projects) =
      ProjectsSuccess;
}
