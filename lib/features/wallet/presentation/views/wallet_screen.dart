import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:sadaqa_app/core/network/api_error_mapper.dart';
import 'package:sadaqa_app/core/theme/app_spacing.dart';
import 'package:sadaqa_app/core/utils/currency_formatter.dart';
import 'package:sadaqa_app/features/wallet/presentation/viewmodels/wallet_viewmodel.dart';
import 'package:sadaqa_app/features/wallet/presentation/widgets/deposit_sheet.dart';
import 'package:sadaqa_app/features/wallet/presentation/widgets/transaction_tile.dart';
import 'package:sadaqa_app/features/wallet/presentation/widgets/withdraw_sheet.dart';
import 'package:sadaqa_app/l10n/generated/app_localizations.dart';
import 'package:sadaqa_app/shared/widgets/app_card.dart';
import 'package:sadaqa_app/shared/widgets/app_snackbar.dart';
import 'package:sadaqa_app/shared/widgets/empty_state_view.dart';
import 'package:sadaqa_app/shared/widgets/error_state_view.dart';
import 'package:sadaqa_app/shared/widgets/section_header.dart';
import 'package:sadaqa_app/shared/widgets/shimmer_box.dart';

class WalletScreen extends ConsumerStatefulWidget {
  const WalletScreen({super.key});

  @override
  ConsumerState<WalletScreen> createState() => _WalletScreenState();
}

class _WalletScreenState extends ConsumerState<WalletScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => ref.read(walletViewModelProvider.notifier).load());
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(walletViewModelProvider);
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.walletTitle)),
      body: RefreshIndicator(
        onRefresh: () => ref.read(walletViewModelProvider.notifier).load(),
        child: state.isLoading && state.wallet == null
            ? ListView(
                padding: const EdgeInsets.all(AppSpacing.md),
                children: const [
                  ShimmerBox(height: 140, width: double.infinity),
                  SizedBox(height: AppSpacing.lg),
                  ShimmerListSkeleton(),
                ],
              )
            : state.failure != null && state.wallet == null
            ? ErrorStateView(
                message: state.failure!.localized(context),
                onRetry: () => ref.read(walletViewModelProvider.notifier).load(),
              )
            : ListView(
                padding: const EdgeInsets.all(AppSpacing.md),
                children: [
                  AppCard(
                    color: colorScheme.primary,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.balanceLabel,
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: colorScheme.onPrimary),
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        Text(
                          AppCurrency.format(state.wallet?.formattedBalance ?? "0.00"),
                          style: Theme.of(context).textTheme.headlineMedium?.copyWith(color: colorScheme.onPrimary),
                        ),
                        const SizedBox(height: AppSpacing.md),
                        Row(
                          children: [
                            Expanded(
                              child: FilledButton.tonal(
                                onPressed: () => _openDeposit(context),
                                child: Text(l10n.deposit),
                              ),
                            ),
                            const SizedBox(width: AppSpacing.sm),
                            Expanded(
                              child: OutlinedButton(
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: colorScheme.onPrimary,
                                  side: BorderSide(color: colorScheme.onPrimary.withValues(alpha: 0.6)),
                                ),
                                onPressed: () => _openWithdraw(context),
                                child: Text(l10n.withdraw),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  SectionHeader(
                    title: l10n.transactionsTitle,
                    onSeeAll: () => context.pushNamed("wallet-transactions"),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  if (state.transactions.isEmpty)
                    EmptyStateView(message: l10n.noTransactions, icon: Icons.receipt_long_outlined)
                  else
                    ...state.transactions.take(5).map((transaction) => TransactionTile(transaction: transaction)),
                ],
              ),
      ),
    );
  }

  Future<void> _openDeposit(BuildContext context) async {
    final success = await showDepositSheet(context);
    if (success == true && context.mounted) {
      AppSnackbar.showSuccess(context, AppLocalizations.of(context).depositSuccess);
    }
  }

  Future<void> _openWithdraw(BuildContext context) async {
    final success = await showWithdrawSheet(context);
    if (success == true && context.mounted) {
      AppSnackbar.showSuccess(context, AppLocalizations.of(context).withdrawSuccess);
    }
  }
}
