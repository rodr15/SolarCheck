import 'package:material_ui/material_ui.dart';

class StepCard extends StatelessWidget {
  final String? stepNumber;
  final String title;
  final String? subtitle;
  final Widget? bottomExtracontent;
  final Widget? sideExtraContent;
  final void Function()? onTap;
  const StepCard({
    super.key,
    this.stepNumber,
    required this.title,
    this.subtitle,
    this.bottomExtracontent,
    this.sideExtraContent,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Card(
        child: Container(
          margin: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: sideExtraContent != null
                ? MainAxisAlignment.spaceBetween
                : MainAxisAlignment.start,
            children: [
              if (stepNumber != null && stepNumber!.isNotEmpty)
                Container(
                  padding:
                      const EdgeInsets.symmetric(vertical: 3, horizontal: 6),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(5),
                    color: Theme.of(context).highlightColor,
                    shape: BoxShape.rectangle,
                  ),
                  child: Text(
                    stepNumber!,
                    style: Theme.of(context)
                        .textTheme
                        .titleMedium!
                        .copyWith(color: Theme.of(context).primaryColor),
                  ),
                ),
              Flexible(
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 10),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                      ),
                      if (subtitle != null && subtitle!.isNotEmpty)
                        Text(
                          subtitle!,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      if (bottomExtracontent != null) ...[bottomExtracontent!],
                    ],
                  ),
                ),
              ),
              if (sideExtraContent != null) sideExtraContent!,
            ],
          ),
        ),
      ),
    );
  }
}
