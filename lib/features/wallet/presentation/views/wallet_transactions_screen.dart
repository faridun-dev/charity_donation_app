import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sadaqa_app/core/theme/app_spacing.dart';
import 'package:sadaqa_app/features/wallet/data/models/transaction_model.dart';
import 'package:sadaqa_app/features/wallet/presentation/viewmodels/wallet_viewmodel.dart';
import 'package:sadaqa_app/features/wallet/presentation/widgets/transaction_tile.dart';
import 'package:sadaqa_app/l10n/generated/app_localizations.dart';
import 'package:sadaqa_app/shared/widgets/empty_state_view.dart';

enum _TransactionFilter { all, deposit, withdraw }

class WalletTransactionsScreen extends ConsumerStatefulWidget {
  const WalletTransactionsScreen({super.key});

  @override
  ConsumerState<WalletTransactionsScreen> createState() => _WalletTransactionsScreenState();
}

class _WalletTransactionsScreenState extends ConsumerState<WalletTransactionsScreen> {
  _TransactionFilter _filter = _TransactionFilter.all;

  bool _matchesFilter(TransactionModel transaction) => switch (_filter) {
    _TransactionFilter.all => true,
    _TransactionFilter.deposit => transaction.isDeposit,
    _TransactionFilter.withdraw => transaction.isWithdrawal,
  };

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final transactions = ref
        .watch(walletViewModelProvider.select((state) => state.transactions))
        .where(_matchesFilter)
        .toList();

    return Scaffold(
      appBar: AppBar(title: Text(l10n.transactionsTitle)),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Wrap(
              spacing: AppSpacing.sm,
              children: [
                ChoiceChip(
                  label: Text(l10n.filterAll),
                  selected: _filter == _TransactionFilter.all,
                  onSelected: (_) => setState(() => _filter = _TransactionFilter.all),
                ),
                ChoiceChip(
                  label: Text(l10n.filterDeposit),
                  selected: _filter == _TransactionFilter.deposit,
                  onSelected: (_) => setState(() => _filter = _TransactionFilter.deposit),
                ),
                ChoiceChip(
                  label: Text(l10n.filterWithdraw),
                  selected: _filter == _TransactionFilter.withdraw,
                  onSelected: (_) => setState(() => _filter = _TransactionFilter.withdraw),
                ),
              ],
            ),
          ),
          Expanded(
            child: transactions.isEmpty
                ? EmptyStateView(message: l10n.noTransactions, icon: Icons.receipt_long_outlined)
                : ListView.separated(
                    padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
                    itemCount: transactions.length,
                    separatorBuilder: (context, index) => const Divider(),
                    itemBuilder: (context, index) => TransactionTile(transaction: transactions[index]),
                  ),
          ),
        ],
      ),
    );
  }
}
