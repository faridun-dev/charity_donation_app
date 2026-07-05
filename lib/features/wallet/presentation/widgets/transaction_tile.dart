import 'package:flutter/material.dart';
import 'package:sadaqa_app/core/theme/app_colors.dart';
import 'package:sadaqa_app/core/utils/currency_formatter.dart';
import 'package:sadaqa_app/core/utils/date_formatter.dart';
import 'package:sadaqa_app/features/wallet/data/models/transaction_model.dart';
import 'package:sadaqa_app/l10n/generated/app_localizations.dart';

class TransactionTile extends StatelessWidget {
  final TransactionModel transaction;

  const TransactionTile({super.key, required this.transaction});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colorScheme = Theme.of(context).colorScheme;
    final semanticColors = context.semanticColors;
    final isDeposit = transaction.isDeposit;

    final amountColor = isDeposit ? semanticColors.success : colorScheme.error;
    final amountPrefix = isDeposit ? "+" : "-";

    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: CircleAvatar(
        backgroundColor: isDeposit ? semanticColors.successContainer : colorScheme.errorContainer,
        child: Icon(
          isDeposit ? Icons.arrow_downward_rounded : Icons.arrow_upward_rounded,
          color: isDeposit ? semanticColors.onSuccessContainer : colorScheme.onErrorContainer,
        ),
      ),
      title: Text(isDeposit ? l10n.transactionTypeDeposit : l10n.transactionTypeWithdraw),
      subtitle: Text(AppDateFormatter.mediumDate(transaction.createdAt, Localizations.localeOf(context).languageCode)),
      trailing: Text(
        "$amountPrefix${AppCurrency.format((transaction.amount ?? 0).toStringAsFixed(2))}",
        style: Theme.of(context).textTheme.titleSmall?.copyWith(color: amountColor),
      ),
    );
  }
}
