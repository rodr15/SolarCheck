import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:solar_check/core/di/injection.dart';
import 'package:solar_check/features/projects/presentation/bloc/create_project_bloc/create_project.bloc.dart';
import 'package:solar_check/features/projects/presentation/bloc/inspection_resume_bloc/inspection_resume.bloc.dart';
import 'package:solar_check/features/projects/presentation/bloc/projects_bloc/projects.bloc.dart';
import 'package:solar_check/features/projects/presentation/bloc/questionary_bloc/questionary.bloc.dart';
import 'package:solar_check/features/projects/presentation/screens/screens.dart';

part 'projects.route.g.dart';

@TypedGoRoute<ProjectsRoute>(
  path: '/',
  routes: [
    TypedGoRoute<CreateProjectRoute>(path: 'create'),
    TypedGoRoute<InspectionResumeRoute>(
      path: ':projectId/resume',
      routes: [
        TypedGoRoute<InspectionQuestionaryRoute>(
          path: ':inspectionId/questionary',
        ),
      ],
    ),
  ],
)
class ProjectsRoute extends GoRouteData with $ProjectsRoute {
  const ProjectsRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (_) => getIt<ProjectsBloc>()..add(const ProjectsEvent.load()),
      child: const ProjectsScreen(),
    );
  }
}

class CreateProjectRoute extends GoRouteData with $CreateProjectRoute {
  const CreateProjectRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (_) => getIt<CreateProjectBloc>(),
      child: const CreateProjectScreen(),
    );
  }
}

class InspectionResumeRoute extends GoRouteData with $InspectionResumeRoute {
  const InspectionResumeRoute({this.projectId, this.inspectionId});

  final String? projectId;
  final String? inspectionId;

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (_) => getIt<InspectionResumeBloc>()
        ..add(
          InspectionResumeEvent.load(
            projectId: projectId,
            inspectionId: inspectionId,
          ),
        ),
      child: const InspectionResumeScreen(),
    );
  }
}

class InspectionQuestionaryRoute extends GoRouteData
    with $InspectionQuestionaryRoute {
  const InspectionQuestionaryRoute({
    required this.inspectionId,
    required this.projectId,
  });

  final String projectId;
  final String inspectionId;

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (_) =>
          getIt<QuestionaryBloc>()..add(QuestionaryEvent.started(inspectionId)),
      child: const InspectionQuestionaryScreen(),
    );
  }
}
