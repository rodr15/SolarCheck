import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:formz/formz.dart';
import 'package:material_ui/material_ui.dart';
import 'package:solar_check/features/projects/domain/entities/project_type.dart';
import 'package:solar_check/features/projects/presentation/bloc/create_project_bloc/create_project.bloc.dart';
import 'package:solar_check/features/projects/presentation/routes/projects.route.dart';
import 'package:solar_check/features/projects/presentation/widgets/option_card.dart';
import 'package:solar_check/features/projects/presentation/widgets/title_with_subtitle.dart';
import 'package:solar_check/i18n/strings.g.dart';

class CreateProjectScreen extends StatelessWidget {
  const CreateProjectScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocConsumer<CreateProjectBloc, CreateProjectState>(
        listener: (context, state) {
          if (state.status.isSuccess) {
            InspectionResumeRoute(projectId: state.projectId).go(context);
          }
        },
        builder: (context, state) {
          final bloc = context.read<CreateProjectBloc>();
          final ProjectType selectedType = state.type.value;
          return SafeArea(
            child: Scaffold(
              appBar: AppBar(
                title: Row(
                  spacing: 10,
                  children: [
                    Icon(
                      Icons.add_circle_outline_sharp,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                    Text(
                      t.project.createProject,
                      style: Theme.of(context)
                          .textTheme
                          .titleLarge!
                          .copyWith(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
              body: Padding(
                padding: const EdgeInsets.all(10.0),
                child: SingleChildScrollView(
                  child: Column(
                    spacing: 50,
                    children: [
                      Column(
                        children: [
                          TitleWithSubtitle(
                            title: t.project.projectName,
                            titleIcon: Icons.solar_power,
                            subTitle: t.required,
                          ),
                          const SizedBox(
                            height: 20,
                          ),
                          TextField(
                            onChanged: (name) =>
                                bloc.add(CreateProjectEvent.nameChanged(name)),
                            decoration: InputDecoration(
                              prefixIcon: const Icon(Icons.assignment_ind),
                              labelText: t.project.inputs.project.label,
                              hintText: t.project.inputs.project.hintText,
                            ),
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          Row(
                            children: [
                              const Icon(Icons.info_outline),
                              const SizedBox(
                                width: 10,
                              ),
                              Flexible(
                                child: Text(t.project.tooltip.nameTooltip),
                              ),
                            ],
                          ),
                        ],
                      ),
                      Column(
                        children: [
                          TitleWithSubtitle(
                            title: t.project.projectType,
                            titleIcon: Icons.category_outlined,
                            subTitle: t.project.base,
                          ),
                          const SizedBox(
                            height: 20,
                          ),
                          ...ProjectType.values.map(
                            (type) => OptionCard(
                              text: type.text,
                              value: type.toString(),
                              isSelected: type == selectedType,
                              icon: Icons.grid_view,
                              color: Theme.of(context).colorScheme.primary,
                              onClick: () => bloc.add(
                                CreateProjectEvent.typeChanged(type),
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: state.isValid
                              ? () => bloc.add(
                                    const CreateProjectEvent.formSubmitted(),
                                  )
                              : null,
                          child: state.status.isInProgress
                              ? CircularProgressIndicator.adaptive(
                                  padding: const EdgeInsets.all(4),
                                  backgroundColor:
                                      Theme.of(context).colorScheme.onPrimary,
                                )
                              : Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  spacing: 10,
                                  children: [
                                    const Icon(Icons.play_circle_fill_outlined),
                                    Text(t.project.buttons.initProject),
                                  ],
                                ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
