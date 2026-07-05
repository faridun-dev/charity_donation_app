import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sadaqa_app/core/theme/app_spacing.dart';
import 'package:sadaqa_app/features/wallet/data/models/withdraw_request_model.dart';
import 'package:sadaqa_app/features/wallet/presentation/viewmodels/wallet_viewmodel.dart';
import 'package:sadaqa_app/l10n/generated/app_localizations.dart';
import 'package:sadaqa_app/shared/widgets/primary_button.dart';

Future<bool?> showWithdrawSheet(BuildContext context) {
  return showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: true,
    builder: (context) => const _WithdrawSheetContent(),
  );
}

class _WithdrawSheetContent extends ConsumerStatefulWidget {
  const _WithdrawSheetContent();

  @override
  ConsumerState<_WithdrawSheetContent> createState() => _WithdrawSheetContentState();
}

class _WithdrawSheetContentState extends ConsumerState<_WithdrawSheetContent> {
  final _formKey = GlobalKey<FormState>();
  final _amountCtrl = TextEditingController();
  final _descriptionCtrl = TextEditingController();

  @override
  void dispose() {
    _amountCtrl.dispose();
    _descriptionCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final walletState = ref.watch(walletViewModelProvider);
    final balance = walletState.wallet?.balance ?? 0;

    return Padding(
      padding: EdgeInsets.only(
        left: AppSpacing.lg,
        right: AppSpacing.lg,
        top: AppSpacing.lg,
        bottom: MediaQuery.of(context).viewInsets.bottom + AppSpacing.lg,
      ),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(l10n.withdrawTitle, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: AppSpacing.lg),
            TextFormField(
              controller: _amountCtrl,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(labelText: l10n.amountLabel),
              validator: (value) {
                final amount = num.tryParse(value ?? "");
                if (value == null || value.isEmpty) return l10n.amountRequired;
                if (amount == null || amount <= 0 || amount > balance) return l10n.amountInvalid;
                return null;
              },
            ),
            const SizedBox(height: AppSpacing.md),
            TextFormField(
              controller: _descriptionCtrl,
              decoration: InputDecoration(labelText: l10n.descriptionLabel),
            ),
            const SizedBox(height: AppSpacing.lg),
            PrimaryButton(
              buttonLabel: l10n.withdraw,
              isLoading: walletState.isSubmitting,
              onPressed: () => _submit(context),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _submit(BuildContext context) async {
    if (!_formKey.currentState!.validate()) return;

    final request = WithdrawRequest(
      amount: num.parse(_amountCtrl.text),
      description: _descriptionCtrl.text.isEmpty ? null : _descriptionCtrl.text,
    );

    final success = await ref.read(walletViewModelProvider.notifier).withdraw(request);
    if (context.mounted) Navigator.of(context).pop(success);
  }
}
