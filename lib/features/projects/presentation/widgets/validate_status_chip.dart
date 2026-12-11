import 'package:material_ui/material_ui.dart';
import 'package:solar_check/features/projects/domain/entities/validation.status.dart';

class ValidateStatusChip extends StatelessWidget {
  final ValidationStatus status;
  final String? optionalText;
  final bool shortText;
  final bool showTooltip;

  const ValidateStatusChip({
    super.key,
    required this.status,
    this.optionalText,
    this.shortText = false,
    this.showTooltip = true,
  });

  @override
  Widget build(BuildContext context) {
    final color = status.getColor(context) == Colors.transparent
        ? status.getColor(context).withValues(alpha: 0.5)
        : status.getColor(context);

    final statusText = shortText ? status.shortText : status.text;
    final text = optionalText ?? statusText;

    final chip = Chip(
      avatar: Icon(status.icon, color: color, size: 18),
      label: Text(
        text,
        style: Theme.of(context).textTheme.labelSmall!.copyWith(
              color: color,
              fontWeight: FontWeight.bold,
            ),
      ),
      backgroundColor: color.withValues(alpha: 0.1),
      side: BorderSide.none,
    );

    if (!showTooltip) {
      return chip;
    }

    return Tooltip(
      message: status.text,
      triggerMode: TooltipTriggerMode.tap,
      child: chip,
    );
  }
}
