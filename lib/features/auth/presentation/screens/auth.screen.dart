import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:solar_check/features/auth/presentation/auth_bloc/auth.bloc.dart';

class AuthScreen extends StatelessWidget {
  const AuthScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: const Text('Auth')),
        body: BlocListener<AuthBloc, AuthState>(
          listener: (context, state) {
            state.whenOrNull(
              error: (error) {
                /* [ASRF] TODO: Here navigate to register user */
              },
              success: (error) {
                /* [ASRF] TODO: Here navigate to landing */
              },
            );
          },
          child: Center(child: CircularProgressIndicator()),
        ));
  }
}
