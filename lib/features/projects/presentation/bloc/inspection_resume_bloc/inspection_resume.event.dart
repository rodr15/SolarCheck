part of 'inspection_resume.bloc.dart';

@freezed
sealed class InspectionResumeEvent with _$InspectionResumeEvent {
  const factory InspectionResumeEvent.load({
    String? projectId,
    String? inspectionId,
  }) = _Load;
}
