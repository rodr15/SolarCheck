import 'package:flutter/foundation.dart';
import 'package:go_router/go_router.dart';
import 'package:injectable/injectable.dart';
import 'package:solar_check/core/router/router.stream.dart';
import 'package:solar_check/features/auth/presentation/bloc/auth/auth.bloc.dart';
import 'package:solar_check/features/auth/presentation/routes/routes/auth.route.dart'
    as auth_routes;
import 'package:solar_check/features/projects/presentation/routes/projects.route.dart'
    as project_routes;

@singleton
class AppRouter {
  AppRouter(this._authBloc);

  final AuthBloc _authBloc;

  late final GoRouter router = GoRouter(
    debugLogDiagnostics: kDebugMode,
    initialLocation: const auth_routes.AuthRoute().location,
    refreshListenable: GoRouterRefreshStream(_authBloc.stream),
    routes: [
      ...auth_routes.$appRoutes,
      ...project_routes.$appRoutes,
    ],
    redirect: (context, state) {
      final currentLocation = state.matchedLocation;
      final authLocation = const auth_routes.AuthRoute().location;
      final registerLocation = const auth_routes.RegisterRoute().location;
      final projectsLocation = const project_routes.ProjectsRoute().location;

      final isInAuthFlow = currentLocation == authLocation ||
          currentLocation == registerLocation;

      final targetLocation = _authBloc.state.whenOrNull(
        loading: () => authLocation,
        error: (_) => registerLocation,
        empty: () => registerLocation,
        success: (_) => isInAuthFlow ? projectsLocation : null,
      );

      if (targetLocation == null || targetLocation == currentLocation) {
        return null;
      }

      return targetLocation;
    },
  );
}
