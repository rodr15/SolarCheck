import 'package:material_ui/material_ui.dart';
import 'package:solar_check/features/projects/domain/entities/validation.status.dart';

class ValidationOptionButton extends StatelessWidget {
  const ValidationOptionButton({
    super.key,
    required this.status,
    required this.onPressed,
  });

  final ValidationStatus status;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final color = status.getColor(context);
    final textTheme = Theme.of(context).textTheme;

    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: color.withValues(alpha: 0.1),
          foregroundColor: color,
          elevation: 0,
          shadowColor: Colors.transparent,
          surfaceTintColor: Colors.transparent,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        ),
        onPressed: onPressed,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Icon(status.icon, size: 20),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                status.text,
                textAlign: TextAlign.end,
                style: textTheme.titleMedium?.copyWith(
                  color: color,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
