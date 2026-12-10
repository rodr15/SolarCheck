import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:solar_check/features/projects/presentation/bloc/projects_bloc/projects.bloc.dart';
import 'package:solar_check/features/projects/presentation/widgets/empty_projects.dart';
import 'package:solar_check/features/projects/presentation/widgets/list_projects.dart';

class ProjectsScreen extends StatelessWidget {
  const ProjectsScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<ProjectsBloc, ProjectsState>(
          builder: (context, state) {
            return switch (state) {
              ProjectsInitial() => const SizedBox.shrink(),
              ProjectsLoading() =>
                const Center(child: CircularProgressIndicator()),
              ProjectsEmpty() => const LandingEmptyProjects(),
              ProjectsError(:final message) =>
                Center(child: Text('Error: $message')),
              ProjectsSuccess(:final projects) =>
                ListProjects(projects: projects),
            };
          },
        ),
      ),
    );
  }
}
