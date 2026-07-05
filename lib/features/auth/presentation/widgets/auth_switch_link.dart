import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AuthSwitchLink extends StatelessWidget {
  final String promptText;
  final String linkText;
  final String targetRouteName;

  const AuthSwitchLink({super.key, required this.promptText, required this.linkText, required this.targetRouteName});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final bodyStyle = Theme.of(context).textTheme.bodyMedium;

    return RichText(
      text: TextSpan(
        children: [
          TextSpan(
            text: "$promptText ",
            style: bodyStyle?.copyWith(color: colorScheme.onSurface),
          ),
          TextSpan(
            text: linkText,
            style: bodyStyle?.copyWith(color: colorScheme.primary, fontWeight: FontWeight.w600),
            recognizer: TapGestureRecognizer()..onTap = () => context.goNamed(targetRouteName),
          ),
        ],
      ),
    );
  }
}
