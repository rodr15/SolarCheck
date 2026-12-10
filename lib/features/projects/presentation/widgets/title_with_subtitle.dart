import 'package:material_ui/material_ui.dart';

class TitleWithSubtitle extends StatelessWidget {
  final String title;
  final IconData? titleIcon;
  final String subTitle;
  final VoidCallback? subTitleOnPressed;

  const TitleWithSubtitle({
    super.key,
    required this.title,
    this.titleIcon,
    required this.subTitle,
    this.subTitleOnPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            if (titleIcon != null) ...[
              Icon(
                titleIcon,
                size: 18,
                color: Theme.of(context).colorScheme.primary,
              ),
            ],
            const SizedBox(
              width: 10,
            ),
            Text(
              title,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
          ],
        ),
        subTitleOnPressed != null
            ? TextButton(
                onPressed: subTitleOnPressed,
                child: Text(subTitle),
              )
            : Text(
                subTitle,
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: Theme.of(context).colorScheme.primary,
                    ),
              ),
      ],
    );
  }
}
