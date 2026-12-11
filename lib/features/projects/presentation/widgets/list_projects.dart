import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:solar_check/features/projects/domain/entities/project_list_item.dart';
import 'package:solar_check/features/projects/domain/entities/validation.status.dart';
import 'package:solar_check/features/projects/presentation/bloc/projects_bloc/projects.bloc.dart';
import 'package:solar_check/features/projects/presentation/routes/projects.route.dart';
import 'package:solar_check/features/projects/presentation/widgets/title_with_subtitle.dart';
import 'package:solar_check/features/projects/presentation/widgets/validate_status_chip.dart';
import 'package:solar_check/i18n/strings.g.dart';

class ListProjects extends StatelessWidget {
  const ListProjects({
    super.key,
    required this.projects,
  });

  final List<ProjectListItem> projects;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TitleWithSubtitle(
              title: t.project.yourProjects,
              subTitle: '',
            ),
            const SizedBox(height: 8),
            ...projects.map((p) {
              final inspectionValues = p.inspectionValidation;
              return Card(
                margin: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 6,
                ),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 5,
                    children: [
                      Text(
                        p.project.name,
                        style: Theme.of(context)
                            .textTheme
                            .bodyLarge!
                            .copyWith(fontWeight: FontWeight.bold),
                      ),
                      LinearProgressIndicator(value: p.progress.fraction),
                      SizedBox(
                        width: double.infinity,
                        child: Wrap(
                          alignment: WrapAlignment.center,
                          runAlignment: WrapAlignment.center,
                          spacing: 8.0,
                          runSpacing: 4.0,
                          children: ValidationStatus.values
                              .map(
                                (s) => ValidateStatusChip(
                                  status: s,
                                  optionalText: '${inspectionValues[s]}',
                                  shortText: true,
                                  showTooltip: true,
                                ),
                              )
                              .toList(),
                        ),
                      ),
                      ElevatedButton(
                        onPressed: () async => InspectionResumeRoute(
                          projectId: p.project.projectId,
                        ).go(context),
                        child: SizedBox(
                          width: double.infinity,
                          child: Center(
                            child: Text(t.inspection.continueInspection),
                          ),
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        spacing: 5,
                        children: [
                          Expanded(
                            child: ElevatedButton.icon(
                              onPressed: () => context
                                  .read<ProjectsBloc>()
                                  .add(ProjectsEvent.share(p.project)),
                              label: Text(t.whatsapp),
                              icon: const Icon(Icons.message),
                            ),
                          ),
                          Expanded(
                            child: ElevatedButton.icon(
                              onPressed: () => context
                                  .read<ProjectsBloc>()
                                  .add(ProjectsEvent.download(p.project)),
                              label: Text(t.save),
                              icon: const Icon(Icons.save),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            }),
            const SizedBox(height: 12),
            Center(
              child: ElevatedButton(
                onPressed: () => const CreateProjectRoute().go(context),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.add_outlined),
                    const SizedBox(width: 8),
                    Text(t.project.createProject),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
