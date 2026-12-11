import 'package:material_ui/material_ui.dart';
import 'package:solar_check/features/projects/domain/entities/validation.status.dart';
import 'package:solar_check/features/projects/presentation/routes/projects.route.dart';
import 'package:solar_check/features/projects/presentation/widgets/step_card.dart';
import 'package:solar_check/features/projects/presentation/widgets/validate_status_chip.dart';

class LandingEmptyProjects extends StatelessWidget {
  const LandingEmptyProjects({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          height: 300,
          child: Card(
            margin: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: Theme.of(context).highlightColor,
                    shape: BoxShape.circle,
                    border: BoxBorder.all(
                      color: Theme.of(context).hoverColor,
                      width: 15,
                    ),
                  ),
                  child: Icon(
                    Icons.solar_power,
                    color: Theme.of(context).colorScheme.primary,
                    size: 40,
                  ),
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'No hay proyectos registrados',
                      style: Theme.of(context)
                          .textTheme
                          .bodyLarge!
                          .copyWith(fontWeight: FontWeight.bold),
                    ),
                    Text(
                      'Comienza una nueva inspección técnica en terreno. Todos tus datos se guardarán en tus dispositivo',
                      style: Theme.of(context).textTheme.bodyMedium!,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
                ElevatedButton(
                  onPressed: () => const CreateProjectRoute().go(context),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.add_outlined),
                      Text('Crea nuevo proyecto'),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        Container(
          margin: const EdgeInsets.all(10),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Flujo rápido en 3 pasos'),
                  Text(
                    'Guia rapida',
                    style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                          color: Theme.of(context).colorScheme.primary,
                        ),
                  ),
                ],
              ),
              const StepCard(
                stepNumber: '1',
                title: 'Crea el proyecto',
                subtitle: 'Inicia el proyecto y el tipo',
              ),
              StepCard(
                stepNumber: '2',
                title: 'Evaluacion visual',
                subtitle: 'Valida rapidamente',
                bottomExtracontent: Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 8,
                  runSpacing: 2,
                  children: ValidationStatus.values
                      .map((s) => ValidateStatusChip(status: s))
                      .toList(),
                ),
              ),
              const StepCard(
                stepNumber: '3',
                title: 'Exporta el excel',
                subtitle: 'Genera el excel y envialo directo por whatsapp',
              ),
            ],
          ),
        ),
      ],
    );
  }
}
