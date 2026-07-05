import 'package:flutter/material.dart';
import 'package:sadaqa_app/core/theme/app_spacing.dart';
import 'package:sadaqa_app/core/utils/date_formatter.dart';
import 'package:sadaqa_app/features/subscriptions/data/models/subscription_model.dart';
import 'package:sadaqa_app/l10n/generated/app_localizations.dart';
import 'package:sadaqa_app/shared/widgets/app_card.dart';

class SubscriptionStatusCard extends StatelessWidget {
  final SubscriptionModel? subscription;

  const SubscriptionStatusCard({super.key, this.subscription});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colorScheme = Theme.of(context).colorScheme;
    final locale = Localizations.localeOf(context).languageCode;

    if (subscription == null) {
      return AppCard(
        color: colorScheme.surfaceContainerHigh,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.favorite_outline_rounded, color: colorScheme.primary),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Text(
                    l10n.monthlyDonation,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              l10n.noSubscriptionYet,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: colorScheme.onSurfaceVariant),
            ),
          ],
        ),
      );
    }

    final subscriptionValue = subscription!;
    final isActive = subscriptionValue.isActive;

    return AppCard(
      color: isActive ? colorScheme.primary : colorScheme.surfaceContainerHigh,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.favorite_rounded, color: isActive ? colorScheme.onPrimary : colorScheme.primary),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Text(
                  l10n.monthlyDonation,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(
                    context,
                  ).textTheme.titleMedium?.copyWith(color: isActive ? colorScheme.onPrimary : null),
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Chip(
                label: Text(isActive ? l10n.statusActive : l10n.statusCancelled),
                backgroundColor: isActive
                    ? Color.alphaBlend(colorScheme.onPrimary.withValues(alpha: 0.24), colorScheme.primary)
                    : null,
                labelStyle: isActive ? TextStyle(color: colorScheme.onPrimary) : null,
                side: BorderSide.none,
                surfaceTintColor: Colors.transparent,
                elevation: 0,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          if (subscriptionValue.plan != null)
            Text(
              subscriptionValue.plan!.amount.toStringAsFixed(2),
              style: Theme.of(
                context,
              ).textTheme.headlineMedium?.copyWith(color: isActive ? colorScheme.onPrimary : null),
            ),
          Text(
            l10n.perMonth,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: isActive ? colorScheme.onPrimary.withValues(alpha: 0.85) : colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          if (subscriptionValue.nextBillingDate != null)
            _InfoRow(
              label: l10n.nextBillingDateLabel,
              value: AppDateFormatter.mediumDate(subscriptionValue.nextBillingDate!, locale),
              isActive: isActive,
            ),
          if (subscriptionValue.cancelledAt != null)
            _InfoRow(
              label: l10n.cancelledAtLabel,
              value: AppDateFormatter.mediumDate(subscriptionValue.cancelledAt!, locale),
              isActive: isActive,
            ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isActive;

  const _InfoRow({required this.label, required this.value, required this.isActive});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final color = isActive ? colorScheme.onPrimary.withValues(alpha: 0.85) : colorScheme.onSurfaceVariant;

    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.xs),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: color)),
          Text(value, style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: color)),
        ],
      ),
    );
  }
}
