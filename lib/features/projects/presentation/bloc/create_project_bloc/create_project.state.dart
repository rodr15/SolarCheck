part of 'create_project.bloc.dart';

@freezed
sealed class CreateProjectState with _$CreateProjectState, FormzMixin {
  const CreateProjectState._();
  const factory CreateProjectState({
    @Default(NameInput.pure()) NameInput name,
    @Default(ProjectTypeInput.pure(ProjectType.utilityScale))
    ProjectTypeInput type,
    @Default(FormzSubmissionStatus.initial) FormzSubmissionStatus status,
    @Default('') String projectId,
  }) = _RegisterProjectState;

  @override
  List<FormzInput<dynamic, dynamic>> get inputs => [name, type];
}
