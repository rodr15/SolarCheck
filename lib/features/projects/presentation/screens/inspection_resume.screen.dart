import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:solar_check/features/projects/domain/entities/section.entity.dart';
import 'package:solar_check/features/projects/presentation/bloc/inspection_resume_bloc/inspection_resume.bloc.dart';
import 'package:solar_check/features/projects/presentation/widgets/step_card.dart';
import 'package:solar_check/features/projects/presentation/widgets/title_with_subtitle.dart';
import 'package:solar_check/features/projects/presentation/widgets/validate_status_chip.dart';
import 'package:solar_check/i18n/strings.g.dart';

class InspectionResumeScreen extends StatelessWidget {
  const InspectionResumeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: BlocBuilder<InspectionResumeBloc, InspectionResumeState>(
          builder: (context, state) {
            return state.maybeWhen(
              success: (inspection) {
                return ListView.builder(
                  itemCount: inspection.inspectionAnswers.length,
                  itemBuilder: (_, i) => CollapsibleSectionWidget(
                    section: inspection.inspectionAnswers[i],
                    isTop: true,
                  ),
                );
              },
              error: (error) => Text(t.catalog.error.loading),
              orElse: () => Center(child: CircularProgressIndicator.adaptive()),
            );
          },
        ),
      ),
    );
  }
}

class CollapsibleSectionWidget extends StatelessWidget {
  final SectionEntry section;
  final bool isTop;

  const CollapsibleSectionWidget({
    super.key,
    required this.section,
    this.isTop = false,
  });

  @override
  Widget build(BuildContext context) {
    return switch (section) {
      final Section s => isTop
          ? Column(
              children: [
                TitleWithSubtitle(title: s.title, subTitle: ''),
                ...s.items.map((subSection) {
                  return CollapsibleSectionWidget(section: subSection);
                }),
              ],
            )
          : Card(
              margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
              child: ExpansionTile(
                shape: const Border(),
                collapsedShape: const Border(),
                title: TitleWithSubtitle(
                  title: s.title,
                  subTitle: '',
                ),
                children: s.items.map((subSection) {
                  return Padding(
                    padding: const EdgeInsets.only(
                      left: 5,
                    ),
                    child: CollapsibleSectionWidget(section: subSection),
                  );
                }).toList(),
              ),
            ),
      final SectionItem s => StepCard(
          title: s.title,
          sideExtraContent: ValidateStatusChip(status: s.status),
          onTap: () async {
            // final inspection = context.read<InspectionResumeBloc>().state.maybeWhen(
            //       loaded: (i) => i,
            //       orElse: () => null,
            //     );
            // await context.pushNamed(
            //   RouterConstants.inspectionCalification,
            //   pathParameters: {
            //     'projectId': inspection!.projectId,
            //     'inspectionId': inspection.inspectionId,
            //   },
            //   extra: s,
            // );

            // if (context.mounted) {
            //   context
            //       .read<InspectionResumeBloc>()
            //       .add(InspectionEvent.started(inspection.projectId));
            // }
          }),
      _ => Text('Error'),
    };
  }
}
