import 'package:material_ui/material_ui.dart';
import 'package:solar_check/features/projects/presentation/widgets/title_with_subtitle.dart';

class FieldObservationsCard extends StatelessWidget {
  const FieldObservationsCard({super.key, required this.controller});

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          spacing: 10,
          children: [
            const TitleWithSubtitle(
              title: 'Observaciones de campo',
              subTitle: 'Opcional',
            ),
            TextField(
              controller: controller,
              minLines: 3,
              maxLines: 5,
              textCapitalization: TextCapitalization.sentences,
              keyboardType: TextInputType.multiline,
              decoration: const InputDecoration(
                hintText: 'Ej. Observaciones de la validación...',
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
