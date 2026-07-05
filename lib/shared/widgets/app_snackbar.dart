import 'package:flutter/material.dart';
import 'package:sadaqa_app/core/theme/app_colors.dart';

abstract final class AppSnackbar {
  static void showSuccess(BuildContext context, String message) {
    final semanticColors = context.semanticColors;
    _show(
      context,
      message,
      icon: Icons.check_circle_outline,
      backgroundColor: semanticColors.success,
      foreground: semanticColors.onSuccess,
    );
  }

  static void showError(BuildContext context, String message) {
    final colorScheme = Theme.of(context).colorScheme;
    _show(
      context,
      message,
      icon: Icons.error_outline,
      backgroundColor: colorScheme.error,
      foreground: colorScheme.onError,
    );
  }

  static void _show(
    BuildContext context,
    String message, {
    required IconData icon,
    required Color backgroundColor,
    required Color foreground,
  }) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          backgroundColor: backgroundColor,
          content: Row(
            children: [
              Icon(icon, color: foreground),
              const SizedBox(width: 12),
              Expanded(
                child: Text(message, style: TextStyle(color: foreground)),
              ),
            ],
          ),
        ),
      );
  }
}
