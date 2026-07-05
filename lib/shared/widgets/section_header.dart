import 'package:flutter/material.dart';
import 'package:sadaqa_app/l10n/generated/app_localizations.dart';

class SectionHeader extends StatelessWidget {
  final String title;
  final VoidCallback? onSeeAll;

  const SectionHeader({super.key, required this.title, this.onSeeAll});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: Theme.of(context).textTheme.titleMedium),
        if (onSeeAll != null) TextButton(onPressed: onSeeAll, child: Text(AppLocalizations.of(context).seeAll)),
      ],
    );
  }
}
