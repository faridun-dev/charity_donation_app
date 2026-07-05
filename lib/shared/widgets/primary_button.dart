import 'package:flutter/material.dart';

enum AppButtonVariant { primary, secondary, text }

class PrimaryButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final String buttonLabel;
  final bool isLoading;
  final AppButtonVariant variant;
  final IconData? icon;

  const PrimaryButton({
    super.key,
    required this.onPressed,
    required this.buttonLabel,
    this.isLoading = false,
    this.variant = AppButtonVariant.primary,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final onPressedOrNull = isLoading ? null : onPressed;
    final child = isLoading
        ? SizedBox(
            height: 20,
            width: 20,
            child: CircularProgressIndicator(strokeWidth: 2.5, color: _spinnerColor(context)),
          )
        : icon == null
        ? Text(buttonLabel)
        : Row(
            mainAxisSize: MainAxisSize.min,
            children: [Icon(icon, size: 20), const SizedBox(width: 8), Text(buttonLabel)],
          );

    return switch (variant) {
      AppButtonVariant.primary => FilledButton(onPressed: onPressedOrNull, child: child),
      AppButtonVariant.secondary => OutlinedButton(onPressed: onPressedOrNull, child: child),
      AppButtonVariant.text => TextButton(onPressed: onPressedOrNull, child: child),
    };
  }

  Color _spinnerColor(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return switch (variant) {
      AppButtonVariant.primary => colorScheme.onPrimary,
      AppButtonVariant.secondary => colorScheme.primary,
      AppButtonVariant.text => colorScheme.primary,
    };
  }
}
