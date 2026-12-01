import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:go_router/go_router.dart';
import 'package:injectable/injectable.dart';
import 'package:solar_check/features/auth/presentation/bloc/auth/auth.bloc.dart';
import 'package:solar_check/features/auth/presentation/routes/routes/auth.route.dart'
    as auth_routes;

@lazySingleton
class AppRouter {
  AppRouter(this._authBloc);

  final AuthBloc _authBloc;

  late final GoRouter router = GoRouter(
    initialLocation: const auth_routes.AuthRoute().location,
    refreshListenable: _GoRouterRefreshStream(_authBloc.stream),
    routes: [
      ...auth_routes.$appRoutes,
      // ...project_routes.$appRoutes,
    ],
    redirect: (context, state) {
      final authState = _authBloc.state;

      return authState.whenOrNull(
        loading: () => auth_routes.AuthRoute().location,
        error: (user) => auth_routes.RegisterRoute().location,
        /* [ASRF] TODO:  put the landing page here*/
        // error: (user) => auth_routes.RegisterRoute().location,
      );

      //   return authState.when(
      //     initial: () =>
      //         isLoading ? null : const auth_routes.LoadingRoute().location,
      //     unauthenticated: () =>
      //         isRegister ? null : const auth_routes.RegisterRoute().location,
      //     authenticated: (_) {
      //       if (isLoading || isRegister) {
      //         return const project_routes.LandingRoute().location;
      //       }
      //       return null;
      //     },
      //   );
    },
  );
}

class _GoRouterRefreshStream extends ChangeNotifier {
  _GoRouterRefreshStream(Stream<dynamic> stream) {
    _subscription = stream.asBroadcastStream().listen((_) => notifyListeners());
  }

  late final StreamSubscription<dynamic> _subscription;

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}
