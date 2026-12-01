import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:solar_check/features/auth/presentation/screens/auth.screen.dart';
import 'package:solar_check/features/auth/presentation/screens/register.screen.dart';

part 'auth.route.g.dart';

@TypedGoRoute<AuthRoute>(path: '/auth')
class AuthRoute extends GoRouteData with $AuthRoute {
  const AuthRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const AuthScreen();
  }
}

@TypedGoRoute<RegisterRoute>(path: '/register')
class RegisterRoute extends GoRouteData with $RegisterRoute {
  const RegisterRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const RegisterScreen();
  }
}
