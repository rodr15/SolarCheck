part of 'questionary.bloc.dart';

@freezed
class QuestionaryState with _$QuestionaryState {
  const factory QuestionaryState.initial() = _Initial;
  const factory QuestionaryState.success({
    required SectionItem item,
    required int currentIndex,
    required int totalItems,
  }) = _Success;
  const factory QuestionaryState.loading() = _Loading;
  const factory QuestionaryState.error(String error) = _Error;
  const factory QuestionaryState.finish() = _Finish;
}
