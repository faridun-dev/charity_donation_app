import 'package:flutter/material.dart';
import 'package:sadaqa_app/core/utils/name_initials.dart';
import 'package:sadaqa_app/l10n/generated/app_localizations.dart';

class GreetingHeader extends StatelessWidget {
  final String? userName;

  const GreetingHeader({super.key, this.userName});

  String _greeting(AppLocalizations l10n) {
    final hour = DateTime.now().hour;
    if (hour < 12) return l10n.greetingMorning;
    if (hour < 18) return l10n.greetingAfternoon;
    return l10n.greetingEvening;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colorScheme = Theme.of(context).colorScheme;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              userName != null ? "${_greeting(l10n)}, $userName" : _greeting(l10n),
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            Text(
              l10n.homeSubtitle,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: colorScheme.onSurfaceVariant),
            ),
          ],
        ),
        CircleAvatar(
          radius: 24,
          backgroundColor: colorScheme.primaryContainer,
          child: Text(
            initialsOf(userName),
            style: TextStyle(color: colorScheme.onPrimaryContainer, fontWeight: FontWeight.w600),
          ),
        ),
      ],
    );
  }
}
