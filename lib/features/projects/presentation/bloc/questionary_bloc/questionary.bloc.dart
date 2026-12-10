import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:solar_check/features/projects/data/models/validation.status.dart';
import 'package:solar_check/features/projects/domain/entities/inspection.entity.dart';
import 'package:solar_check/features/projects/domain/entities/inspection.entity.extension.dart';
import 'package:solar_check/features/projects/domain/entities/section.entity.dart';
import 'package:solar_check/features/projects/domain/usecases/get_inpection.usecase.dart';
import 'package:solar_check/features/projects/domain/usecases/save_inspection.usecase.dart';

part 'questionary.bloc.freezed.dart';
part 'questionary.event.dart';
part 'questionary.state.dart';

@injectable
class QuestionaryBloc extends Bloc<QuestionaryEvent, QuestionaryState> {
  QuestionaryBloc({
    required GetInspectionUseCase getInspectionUsecase,
    required SaveInspectionUseCase saveInspectionUseCase,
  })  : _saveInspectionUseCase = saveInspectionUseCase,
        _getInspectionUsecase = getInspectionUsecase,
        super(const QuestionaryState.initial()) {
    on<_Started>(_onStarted);
    on<_Next>(_onNext);
    on<_ForceSaveInspection>(_onForceSaveInspection);
  }

  final GetInspectionUseCase _getInspectionUsecase;
  final SaveInspectionUseCase _saveInspectionUseCase;
  late Inspection _inspection;

  List<SectionItem> _items = [];
  int _currentIndex = 0;

  Future<void> _onStarted(
    _Started event,
    Emitter<QuestionaryState> emit,
  ) async {
    emit(const QuestionaryState.loading());

    final inspection = await _getInspectionUsecase.call(event.inspectionId);

    _inspection = inspection;
    _items = _inspection.inspectionAnswers
        .expand((section) => section.getFlattenItems())
        .toList();

    if (_items.isEmpty) {
      emit(const QuestionaryState.finish());
      return;
    }

    if (event.item != null) {
      final foundIndex = _items.indexOf(event.item!);
      _currentIndex = foundIndex != -1 ? foundIndex : 0;
    } else {
      _currentIndex = 0;
    }

    _emitCurrentItem(emit);
  }

  Future<void> _onNext(
    _Next event,
    Emitter<QuestionaryState> emit,
  ) async {
    if (_items.isEmpty || _currentIndex >= _items.length) {
      await _saveAndFinish(emit);
      return;
    }

    final currentItem = _items[_currentIndex];

    final updatedItem = currentItem.copyWith(
      status: event.status,
      comments: event.comments,
    );

    _inspection = _inspection.updateSectionItem(
      previousItem: currentItem,
      updatedItem: updatedItem,
    );

    _items = _inspection.getAllFlattenItems();

    final nextIndex = _currentIndex + 1;
    if (nextIndex < _items.length) {
      _currentIndex = nextIndex;
      await _onForceSaveInspection(event, emit);
      _emitCurrentItem(emit);
    } else {
      await _saveAndFinish(emit);
    }
  }

  Future<void> _saveAndFinish(Emitter<QuestionaryState> emit) async {
    emit(const QuestionaryState.loading());
    _inspection = _inspection.copyWith(updatedAt: DateTime.now());
    await _saveInspectionUseCase.call(_inspection);
    emit(const QuestionaryState.finish());
  }

  Future<void> _onForceSaveInspection(
    QuestionaryEvent event,
    Emitter<QuestionaryState> emit,
  ) async {
    _inspection = _inspection.copyWith(updatedAt: DateTime.now());
    await _saveInspectionUseCase.call(_inspection);
  }

  void _emitCurrentItem(Emitter<QuestionaryState> emit) {
    emit(
      QuestionaryState.success(
        item: _items[_currentIndex],
        currentIndex: _currentIndex,
        totalItems: _items.length,
      ),
    );
  }
}
