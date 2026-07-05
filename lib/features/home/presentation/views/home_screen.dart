import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:sadaqa_app/core/theme/app_spacing.dart';
import 'package:sadaqa_app/features/auth/presentation/viewmodels/session_viewmodel.dart';
import 'package:sadaqa_app/features/home/presentation/viewmodels/home_viewmodel.dart';
import 'package:sadaqa_app/features/home/presentation/widgets/greeting_header.dart';
import 'package:sadaqa_app/features/home/presentation/widgets/wallet_summary_card.dart';
import 'package:sadaqa_app/features/subscriptions/presentation/viewmodels/subscriptions_viewmodel.dart';
import 'package:sadaqa_app/features/subscriptions/presentation/widgets/subscription_status_card.dart';
import 'package:sadaqa_app/features/wallet/presentation/viewmodels/wallet_viewmodel.dart';
import 'package:sadaqa_app/features/wallet/presentation/widgets/deposit_sheet.dart';
import 'package:sadaqa_app/l10n/generated/app_localizations.dart';
import 'package:sadaqa_app/shared/widgets/app_snackbar.dart';
import 'package:sadaqa_app/shared/widgets/section_header.dart';
import 'package:sadaqa_app/shared/widgets/shimmer_box.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => ref.read(homeViewModelProvider.notifier).refreshAll());
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final session = ref.watch(sessionViewModelProvider);
    final walletState = ref.watch(walletViewModelProvider);
    final subscriptionsState = ref.watch(subscriptionsViewModelProvider);

    final isFirstLoad =
        walletState.wallet == null && subscriptionsState.plans.isEmpty && (walletState.isLoading || session.isLoading);

    return Scaffold(
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () => ref.read(homeViewModelProvider.notifier).refreshAll(),
          child: ListView(
            padding: const EdgeInsets.all(AppSpacing.md),
            children: [
              GreetingHeader(userName: session.user?.name),
              const SizedBox(height: AppSpacing.lg),
              if (isFirstLoad) ...[
                const ShimmerBox(height: 96, width: double.infinity),
                const SizedBox(height: AppSpacing.md),
                const ShimmerBox(height: 160, width: double.infinity),
              ] else ...[
                WalletSummaryCard(wallet: walletState.wallet, onTap: () => context.goNamed("wallet")),
                const SizedBox(height: AppSpacing.md),
                InkWell(
                  onTap: () => context.goNamed("subscriptions"),
                  borderRadius: BorderRadius.circular(28),
                  child: SubscriptionStatusCard(subscription: subscriptionsState.activeSubscription),
                ),
                const SizedBox(height: AppSpacing.lg),
                SectionHeader(title: l10n.quickActions),
                const SizedBox(height: AppSpacing.sm),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () => _openDeposit(context),
                        icon: const Icon(Icons.add_rounded),
                        label: Text(l10n.deposit),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () => context.pushNamed("wallet-transactions"),
                        icon: const Icon(Icons.receipt_long_outlined),
                        label: Text(l10n.viewTransactions),
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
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
}
