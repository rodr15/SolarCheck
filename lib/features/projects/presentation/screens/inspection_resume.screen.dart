import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:solar_check/features/projects/presentation/bloc/inspection_resume_bloc/inspection_resume.bloc.dart';
import 'package:solar_check/features/projects/presentation/widgets/collapsible_section.dart';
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
              orElse: () =>
                  const Center(child: CircularProgressIndicator.adaptive()),
            );
          },
        ),
      ),
    );
  }
}
