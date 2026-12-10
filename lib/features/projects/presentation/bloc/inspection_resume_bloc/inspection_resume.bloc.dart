import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:solar_check/core/errors/errors.dart';
import 'package:solar_check/features/projects/domain/entities/inspection.entity.dart';
import 'package:solar_check/features/projects/domain/usecases/get_last_inspection.usecase.dart';
import 'package:solar_check/features/projects/domain/usecases/watch_inspection.usecase.dart';

part 'inspection_resume.bloc.freezed.dart';
part 'inspection_resume.event.dart';
part 'inspection_resume.state.dart';

@injectable
class InspectionResumeBloc
    extends Bloc<InspectionResumeEvent, InspectionResumeState> {
  final WatchInspectionUseCase _watchInspection;
  final GetLastInspectionUseCase _getLastInspection;

  InspectionResumeBloc({
    required WatchInspectionUseCase watchInspectionUseCase,
    required GetLastInspectionUseCase getLastInspection,
  })  : _getLastInspection = getLastInspection,
        _watchInspection = watchInspectionUseCase,
        super(const InspectionResumeState.initial()) {
    on<_Load>(_onLoad);
  }

  Future<void> _onLoad(
    _Load event,
    Emitter<InspectionResumeState> emit,
  ) async {
    emit(const InspectionResumeState.loading());
    final String inspectionId = event.inspectionId ??
        (await _getLastInspection.call(event.projectId!)).inspectionId;

    await emit.forEach<Inspection>(
      _watchInspection.call(inspectionId),
      onData: (inspection) => InspectionResumeState.success(inspection),
      onError: (error, _) {
        final code = error is AppException ? error.code : AppErrorCode.unkown;
        return InspectionResumeState.error(code.toString());
      },
    );
  }
}
