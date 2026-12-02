part of 'inspection_resume.bloc.dart';

@freezed
sealed class InspectionResumeState with _$InspectionResumeState {
  const factory InspectionResumeState.initial() = InspectionResumeInitial;
  const factory InspectionResumeState.loading() = InspectionResumeLoading;
  const factory InspectionResumeState.empty() = InspectionResumeEmpty;
  const factory InspectionResumeState.error(String message) =
      InspectionResumeError;
  const factory InspectionResumeState.success(Inspection inspection) =
      InspectionResumeSuccess;
}
