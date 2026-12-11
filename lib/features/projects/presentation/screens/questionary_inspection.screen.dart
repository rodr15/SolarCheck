import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:solar_check/features/projects/domain/entities/validation.status.dart';

import 'package:solar_check/features/projects/presentation/bloc/questionary_bloc/questionary.bloc.dart';
import 'package:solar_check/features/projects/presentation/routes/projects.route.dart';
import 'package:solar_check/features/projects/presentation/widgets/advance_hint.dart';
import 'package:solar_check/features/projects/presentation/widgets/field_observation.dart';
import 'package:solar_check/features/projects/presentation/widgets/inspection_title_card.dart';
import 'package:solar_check/features/projects/presentation/widgets/validation_option_button.dart';

class InspectionQuestionaryScreen extends StatelessWidget {
  const InspectionQuestionaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SafeArea(child: CalificationContent()),
    );
  }
}

class CalificationContent extends StatefulWidget {
  const CalificationContent({super.key});

  @override
  State<CalificationContent> createState() => _CalificationContentState();
}

class _CalificationContentState extends State<CalificationContent> {
  final TextEditingController _commentsController = TextEditingController();

  @override
  void dispose() {
    _commentsController.dispose();
    super.dispose();
  }

  void _onSelectStatus(BuildContext context, ValidationStatus status) {
    final rawComments = _commentsController.text.trim();
    final comments = rawComments.isEmpty ? null : rawComments;
    context.read<QuestionaryBloc>().add(
          QuestionaryEvent.next(
            status: status,
            comments: comments,
          ),
        );

    _commentsController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<QuestionaryBloc, QuestionaryState>(
      listener: (context, state) {
        state.whenOrNull(
          success: (item, _, __) {
            if (item.comments != null) {
              _commentsController.text = item.comments!;
            }
          },
          finish: () => const ProjectsRoute().go(context),
        );
      },
      builder: (context, state) {
        return state.maybeWhen(
          success: (inspectionItem, currentIndex, totalItems) => LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                padding: const EdgeInsets.all(12),
                child: ConstrainedBox(
                  constraints:
                      BoxConstraints(minHeight: constraints.maxHeight - 24),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    spacing: 12,
                    children: [
                      InspectionTitleCard(
                        title: inspectionItem.title,
                        parentTitle: inspectionItem.parentTitle,
                      ),
                      Column(
                        spacing: 12,
                        children: [
                          if (inspectionItem.couldHaveComments)
                            FieldObservationsCard(
                              controller: _commentsController,
                            ),
                          _ValidationOptionsList(
                            onSelect: (status) =>
                                _onSelectStatus(context, status),
                          ),
                          const AutoAdvanceHint(),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
          error: (error) => Center(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                error,
                textAlign: TextAlign.center,
              ),
            ),
          ),
          orElse: () => const Center(
            child: CircularProgressIndicator.adaptive(),
          ),
        );
      },
    );
  }
}

class _ValidationOptionsList extends StatelessWidget {
  const _ValidationOptionsList({required this.onSelect});

  final ValueChanged<ValidationStatus> onSelect;

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 8,
      children: ValidationStatus.selectableValues
          .map(
            (status) => ValidationOptionButton(
              status: status,
              onPressed: () => onSelect(status),
            ),
          )
          .toList(),
    );
  }
}
