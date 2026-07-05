import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sadaqa_app/core/theme/app_spacing.dart';
import 'package:sadaqa_app/features/subscriptions/data/models/subscription_plan_model.dart';
import 'package:sadaqa_app/features/subscriptions/presentation/viewmodels/subscriptions_viewmodel.dart';
import 'package:sadaqa_app/l10n/generated/app_localizations.dart';
import 'package:sadaqa_app/shared/widgets/app_card.dart';
import 'package:sadaqa_app/shared/widgets/primary_button.dart';

Future<bool?> showSubscribeSheet(BuildContext context, SubscriptionPlanModel plan) {
  return showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: true,
    builder: (context) => _SubscribeSheetContent(plan: plan),
  );
}

class _SubscribeSheetContent extends ConsumerWidget {
  final SubscriptionPlanModel plan;

  const _SubscribeSheetContent({required this.plan});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final isSubmitting = ref.watch(subscriptionsViewModelProvider.select((state) => state.isSubmitting));

    return Padding(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(l10n.subscribeConfirmTitle, style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: AppSpacing.md),
          AppCard(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(plan.name, style: Theme.of(context).textTheme.titleMedium),
                    if (plan.description != null)
                      Text(
                        plan.description!,
                        style: Theme.of(
                          context,
                        ).textTheme.bodySmall?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant),
                      ),
                  ],
                ),
                Text(
                  plan.formattedAmount ?? plan.amount.toStringAsFixed(2),
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          PrimaryButton(
            buttonLabel: l10n.subscribeButton,
            isLoading: isSubmitting,
            onPressed: () async {
              final success = await ref.read(subscriptionsViewModelProvider.notifier).subscribe(plan.id);
              if (context.mounted) Navigator.of(context).pop(success);
            },
          ),
        ],
      ),
    );
  }
}
