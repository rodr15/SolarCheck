import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:solar_check/features/projects/domain/entities/project.entity.dart';
import 'package:solar_check/features/projects/domain/entities/project_list_item.dart';
import 'package:solar_check/features/projects/domain/usecases/watch_all_project_with_progress.usecase.dart';

part 'projects.bloc.freezed.dart';
part 'projects.event.dart';
part 'projects.state.dart';

@injectable
class ProjectsBloc extends Bloc<ProjectsEvent, ProjectsState> {
  final WatchAllProjectsWithProgressUseCase _watchProjects;

  ProjectsBloc({required WatchAllProjectsWithProgressUseCase watchProjects})
      : _watchProjects = watchProjects,
        super(const ProjectsState.initial()) {
    on<_Load>(_onLoad);
  }

  Future<void> _onLoad(
    _Load event,
    Emitter<ProjectsState> emit,
  ) async {
    emit(ProjectsState.loading());
    await emit.forEach<List<ProjectListItem>>(_watchProjects.call(),
        onData: (List<ProjectListItem> items) {
          if (items.isEmpty) return ProjectsState.empty();
          return ProjectsState.success(items);
        },
        onError: (error, _) => ProjectsState.error(error.toString()));
  }
}
