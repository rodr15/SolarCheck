import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:solar_check/core/di/injection.dart';
import 'package:solar_check/features/projects/presentation/bloc/projects_bloc/projects.bloc.dart';
import 'package:solar_check/features/projects/presentation/screens/screens.dart';

part 'projects.route.g.dart';

@TypedGoRoute<LandingRoute>(
  path: '/landing',
  routes: [
    TypedGoRoute<CreateInspectionRoute>(path: '/create'),
    TypedGoRoute<ProjectsRoute>(
      path: 'projects',
      routes: [
        TypedGoRoute<InspectionResumeRoute>(
          path: ':projectId/resume',
          routes: [
            TypedGoRoute<InspectionQuestionaryRoute>(
              path: 'questionary',
            ),
          ],
        ),
      ],
    ),
  ],
)
class LandingRoute extends GoRouteData with $LandingRoute {
  const LandingRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const LandingScreen();
}

class CreateInspectionRoute extends GoRouteData with $CreateInspectionRoute {
  const CreateInspectionRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const CreateInspectionScreen();
}

class ProjectsRoute extends GoRouteData with $ProjectsRoute {
  const ProjectsRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (_) => getIt<ProjectsBloc>()..add(ProjectsEvent.load()),
      child: const ProjectsScreen(),
    );
  }
}

class InspectionResumeRoute extends GoRouteData with $InspectionResumeRoute {
  const InspectionResumeRoute({required this.projectId});

  final String projectId;

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      /* [ASRF] TODO: Here init the bloc with projectId: projectId */
      InspectionResumeScreen();
}

class InspectionQuestionaryRoute extends GoRouteData
    with $InspectionQuestionaryRoute {
  const InspectionQuestionaryRoute({
    required this.projectId,
    required this.inspectionId,
  });

  final String projectId;
  final String inspectionId;

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      /* [ASRF] TODO: Here init the bloc with  projectId: projectId,
        inspectionId: inspectionId,*/
      InspectionQuestionaryScreen();
}
