import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:solar_check/features/projects/presentation/bloc/projects_bloc/projects.bloc.dart';

class ProjectsScreen extends StatelessWidget {
  const ProjectsScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Projects')),
      body: BlocBuilder<ProjectsBloc, ProjectsState>(
        builder: (context, state) {
          return switch (state) {
            ProjectsInitial() => const SizedBox.shrink(),
            ProjectsLoading() =>
              const Center(child: CircularProgressIndicator()),
            ProjectsEmpty() =>
              const Center(child: Text('Sin datos disponibles')),
            ProjectsError(:final message) =>
              Center(child: Text('Error: $message')),
            ProjectsSuccess() => const Center(child: Text('Projects cargado')),
          };
        },
      ),
    );
  }
}
