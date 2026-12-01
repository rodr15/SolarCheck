import 'package:go_router/go_router.dart';
import 'package:solar_check/features/auth/presentation/routes/routes/auth.route.dart';

GoRouter createRouter() {
  return GoRouter(
    initialLocation: AuthRoute().location,
    debugLogDiagnostics: true,
    routes: [$authRoute],
    // errorBuilder: (context, state) => NotFoundScreen(),
  );
}
