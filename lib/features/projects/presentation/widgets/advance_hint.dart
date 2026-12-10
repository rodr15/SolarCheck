import 'package:material_ui/material_ui.dart';

class AutoAdvanceHint extends StatelessWidget {
  const AutoAdvanceHint({super.key});

  @override
  Widget build(BuildContext context) {
    final primaryColor = Theme.of(context).colorScheme.primary;

    return Row(
      spacing: 8,
      children: [
        Icon(
          Icons.touch_app_outlined,
          color: primaryColor,
        ),
        const Expanded(
          child: Text(
            'Toca una opción para calificar y avanzar al siguiente item automaticamente',
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }
}
