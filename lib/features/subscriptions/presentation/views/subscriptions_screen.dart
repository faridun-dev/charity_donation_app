import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sadaqa_app/core/network/api_error_mapper.dart';
import 'package:sadaqa_app/core/theme/app_spacing.dart';
import 'package:sadaqa_app/features/subscriptions/data/models/subscription_model.dart';
import 'package:sadaqa_app/features/subscriptions/presentation/viewmodels/subscriptions_viewmodel.dart';
import 'package:sadaqa_app/features/subscriptions/presentation/widgets/subscribe_sheet.dart';
import 'package:sadaqa_app/features/subscriptions/presentation/widgets/subscription_status_card.dart';
import 'package:sadaqa_app/l10n/generated/app_localizations.dart';
import 'package:sadaqa_app/shared/widgets/app_snackbar.dart';
import 'package:sadaqa_app/shared/widgets/error_state_view.dart';
import 'package:sadaqa_app/shared/widgets/primary_button.dart';
import 'package:sadaqa_app/shared/widgets/shimmer_box.dart';

class SubscriptionsScreen extends ConsumerStatefulWidget {
  const SubscriptionsScreen({super.key});

  @override
  ConsumerState<SubscriptionsScreen> createState() => _SubscriptionsScreenState();
}

class _SubscriptionsScreenState extends ConsumerState<SubscriptionsScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => ref.read(subscriptionsViewModelProvider.notifier).load());
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(subscriptionsViewModelProvider);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.subscriptionsTitle)),
      body: RefreshIndicator(
        onRefresh: () => ref.read(subscriptionsViewModelProvider.notifier).load(),
        child: state.isLoading && state.plans.isEmpty
            ? ListView(
                padding: const EdgeInsets.all(AppSpacing.md),
                children: const [ShimmerBox(height: 180, width: double.infinity)],
              )
            : state.failure != null && state.plans.isEmpty
            ? ErrorStateView(
                message: state.failure!.localized(context),
                onRetry: () => ref.read(subscriptionsViewModelProvider.notifier).load(),
              )
            : ListView(
                padding: const EdgeInsets.all(AppSpacing.md),
                children: [
                  SubscriptionStatusCard(subscription: state.activeSubscription),
                  const SizedBox(height: AppSpacing.lg),
                  ..._buildActions(context, state),
                  const SizedBox(height: AppSpacing.sm),
                  Tooltip(
                    message: l10n.changePlanUnavailable,
                    child: PrimaryButton(
                      buttonLabel: l10n.changePlanButton,
                      variant: AppButtonVariant.text,
                      onPressed: null,
                    ),
                  ),
                ],
              ),
      ),
    );
  }

  List<Widget> _buildActions(BuildContext context, SubscriptionsState state) {
    final l10n = AppLocalizations.of(context);
    final active = state.activeSubscription;

    if (active == null) {
      if (state.plans.isEmpty) return const [];
      return [
        PrimaryButton(
          buttonLabel: l10n.subscribeButton,
          isLoading: state.isSubmitting,
          onPressed: () => _openSubscribeSheet(context, state),
        ),
      ];
    }

    if (active.isActive) {
      return [
        PrimaryButton(
          buttonLabel: l10n.retryChargeButton,
          variant: AppButtonVariant.secondary,
          isLoading: state.isSubmitting,
          onPressed: () => _retryCharge(context, active.id),
        ),
        const SizedBox(height: AppSpacing.sm),
        PrimaryButton(
          buttonLabel: l10n.cancelSubscriptionButton,
          variant: AppButtonVariant.text,
          isLoading: state.isSubmitting,
          onPressed: () => _confirmCancel(context, active.id),
        ),
      ];
    }

    return [
      PrimaryButton(
        buttonLabel: l10n.resumeSubscriptionButton,
        isLoading: state.isSubmitting,
        onPressed: () => _resume(context, active.id),
      ),
    ];
  }

  Future<void> _openSubscribeSheet(BuildContext context, SubscriptionsState state) async {
    if (state.plans.isEmpty) return;
    final success = await showSubscribeSheet(context, state.plans.first);
    if (success == true && context.mounted) {
      AppSnackbar.showSuccess(context, AppLocalizations.of(context).subscribeSuccess);
    }
  }

  Future<void> _retryCharge(BuildContext context, int subscriptionId) async {
    final l10n = AppLocalizations.of(context);
    final success = await ref.read(subscriptionsViewModelProvider.notifier).retryCharge(subscriptionId);
    if (!context.mounted) return;
    if (success) {
      AppSnackbar.showSuccess(context, l10n.retryChargeSuccess);
    } else {
      final failure = ref.read(subscriptionsViewModelProvider).failure;
      AppSnackbar.showError(context, failure?.localized(context) ?? l10n.errorUnknown);
    }
  }

  Future<void> _resume(BuildContext context, int subscriptionId) async {
    final l10n = AppLocalizations.of(context);
    final success = await ref.read(subscriptionsViewModelProvider.notifier).resume(subscriptionId);
    if (!context.mounted) return;
    if (success) AppSnackbar.showSuccess(context, l10n.resumeSuccess);
  }

  Future<void> _confirmCancel(BuildContext context, int subscriptionId) async {
    final l10n = AppLocalizations.of(context);
    final reasonCtrl = TextEditingController();

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.cancelConfirmTitle),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.cancelConfirmMessage),
            const SizedBox(height: AppSpacing.md),
            TextField(
              controller: reasonCtrl,
              decoration: InputDecoration(labelText: l10n.cancelReasonLabel),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.of(dialogContext).pop(false), child: Text(l10n.cancel)),
          FilledButton(onPressed: () => Navigator.of(dialogContext).pop(true), child: Text(l10n.confirm)),
        ],
      ),
    );

    if (confirmed != true || !context.mounted) return;

    final reason = reasonCtrl.text.trim().isEmpty ? null : reasonCtrl.text.trim();
    final success = await ref.read(subscriptionsViewModelProvider.notifier).cancel(subscriptionId, reason: reason);
    if (context.mounted && success) {
      AppSnackbar.showSuccess(context, l10n.cancelSuccess);
    }
  }
}
