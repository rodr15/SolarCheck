import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:formz/formz.dart';
import 'package:material_ui/material_ui.dart';
import 'package:solar_check/core/di/injection.dart';
import 'package:solar_check/features/auth/presentation/bloc/auth/auth.bloc.dart';
import 'package:solar_check/features/auth/presentation/bloc/register/register.bloc.dart';
import 'package:solar_check/i18n/strings.g.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<RegisterBloc>(),
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: BlocConsumer<RegisterBloc, RegisterState>(
            listener: (context, state) {
              if (state.status.isSuccess) {
                context.read<AuthBloc>().add(const AuthEvent.load());
              }
            },
            builder: (context, state) {
              final bloc = context.read<RegisterBloc>();

              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Container(
                    width: 100,
                    height: 300,
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.primaryContainer,
                      borderRadius: BorderRadius.circular(100),
                    ),
                    child: Icon(
                      Icons.solar_power_rounded,
                      size: 200,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    spacing: 16,
                    children: [
                      TextField(
                        onChanged: (value) =>
                            bloc.add(RegisterEvent.nameChanged(value)),
                        decoration: InputDecoration(
                          labelText: t.register.inputs.name.label,
                          hintText: t.register.inputs.name.hintText,
                          errorText: state.name.displayError != null
                              ? t.register.inputs.name.errorText
                              : null,
                          border: const OutlineInputBorder(),
                        ),
                      ),
                      TextField(
                        onChanged: (value) =>
                            bloc.add(RegisterEvent.emailChanged(value)),
                        keyboardType: TextInputType.emailAddress,
                        decoration: InputDecoration(
                          labelText: t.register.inputs.email.label,
                          hintText: t.register.inputs.email.hintText,
                          errorText: state.email.displayError != null
                              ? t.register.inputs.email.errorText
                              : null,
                          border: const OutlineInputBorder(),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: state.isValid
                        ? () => bloc.add(const RegisterEvent.formSubmitted())
                        : null,
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    child: !state.isValid && state.status.isInProgress
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator.adaptive(
                              strokeWidth: 2,
                            ),
                          )
                        : Text(
                            t.register.buttons.saveAndContinue,
                            style: const TextStyle(fontSize: 16),
                          ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
