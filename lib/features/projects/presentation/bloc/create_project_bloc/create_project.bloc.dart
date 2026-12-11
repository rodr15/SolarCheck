import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:formz/formz.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:solar_check/features/auth/presentation/inputs/inputs.dart';
import 'package:solar_check/features/projects/domain/entities/project.entity.dart';
import 'package:solar_check/features/projects/domain/entities/project_type.dart';
import 'package:solar_check/features/projects/domain/usecases/create_project_with_inspection.usecase.dart';

part 'create_project.bloc.freezed.dart';
part 'create_project.event.dart';
part 'create_project.state.dart';

@injectable
class CreateProjectBloc extends Bloc<CreateProjectEvent, CreateProjectState> {
  final CreateProjectWithInspectionUseCase _createProject;

  CreateProjectBloc({required CreateProjectWithInspectionUseCase createProject})
      : _createProject = createProject,
        super(const CreateProjectState()) {
    on<_NameChanged>(_onNameChanged);
    on<_TypeChanged>(_onTypeChanged);
    on<_FormSubmitted>(_onFormSubmitted);
  }

  void _onNameChanged(_NameChanged event, Emitter<CreateProjectState> emit) {
    final name = NameInput.dirty(event.name);
    emit(state.copyWith(name: name));
  }

  void _onTypeChanged(_TypeChanged event, Emitter<CreateProjectState> emit) {
    final type = ProjectTypeInput.dirty(event.type);
    emit(state.copyWith(type: type));
  }

  Future<void> _onFormSubmitted(
    CreateProjectEvent event,
    Emitter<CreateProjectState> emit,
  ) async {
    emit(state.copyWith(status: FormzSubmissionStatus.inProgress));

    final isValid = Formz.validate([state.name, state.type]);
    if (!isValid) {
      emit(state.copyWith(status: FormzSubmissionStatus.failure));
      return;
    }
    try {
      final project = Project(name: state.name.value, type: state.type.value);
      await _createProject.call(project);
      emit(
        state.copyWith(
          status: FormzSubmissionStatus.success,
          projectId: project.projectId,
        ),
      );
    } catch (e) {
      emit(state.copyWith(status: FormzSubmissionStatus.failure));
    }
  }
}
