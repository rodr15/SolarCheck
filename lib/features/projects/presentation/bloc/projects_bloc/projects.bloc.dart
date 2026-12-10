import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:solar_check/features/projects/domain/entities/project.entity.dart';
import 'package:solar_check/features/projects/domain/entities/project_list_item.dart';
import 'package:solar_check/features/projects/domain/usecases/download_inspection.usecase.dart';
import 'package:solar_check/features/projects/domain/usecases/get_last_inspection.usecase.dart';
import 'package:solar_check/features/projects/domain/usecases/share_inspection.usecase.dart';
import 'package:solar_check/features/projects/domain/usecases/watch_all_project_with_progress.usecase.dart';

part 'projects.bloc.freezed.dart';
part 'projects.event.dart';
part 'projects.state.dart';

@injectable
class ProjectsBloc extends Bloc<ProjectsEvent, ProjectsState> {
  final WatchAllProjectsWithProgressUseCase _watchProjects;
  final GetLastInspectionUseCase _lastInpsectionUseCase;
  final ShareInspectionUseCase _share;
  final DownloadInspectionUseCase _download;
  ProjectsBloc({
    required WatchAllProjectsWithProgressUseCase watchProjects,
    required GetLastInspectionUseCase lastInpsectionUseCase,
    required ShareInspectionUseCase share,
    required DownloadInspectionUseCase download,
  })  : _download = download,
        _share = share,
        _lastInpsectionUseCase = lastInpsectionUseCase,
        _watchProjects = watchProjects,
        super(const ProjectsState.initial()) {
    on<_Load>(_onLoad);
    on<_Share>(_onShare);
    on<_Download>(_onDownload);
  }

  Future<void> _onLoad(
    _Load event,
    Emitter<ProjectsState> emit,
  ) async {
    emit(const ProjectsState.loading());
    await emit.forEach<List<ProjectListItem>>(
      _watchProjects.call(),
      onData: (List<ProjectListItem> items) {
        if (items.isEmpty) return const ProjectsState.empty();
        return ProjectsState.success(items);
      },
      onError: (error, _) => ProjectsState.error(error.toString()),
    );
  }

  Future<void> _onDownload(_Download event, Emitter<ProjectsState> emit) async {
    final project = event.project;

    try {
      final inspection = await _lastInpsectionUseCase.call(project.projectId);
      await _download.call(inspection);
    } catch (e) {
      emit(ProjectsState.error(e.toString()));
    }
  }

  Future<void> _onShare(_Share event, Emitter<ProjectsState> emit) async {
    final project = event.project;

    try {
      final inspection = await _lastInpsectionUseCase.call(project.projectId);
      await _share.call(inspection);
    } catch (e) {
      emit(ProjectsState.error(e.toString()));
    }
  }
}
