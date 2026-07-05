import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sadaqa_app/core/theme/app_spacing.dart';
import 'package:sadaqa_app/features/wallet/data/models/deposit_models.dart';
import 'package:sadaqa_app/features/wallet/presentation/viewmodels/wallet_viewmodel.dart';
import 'package:sadaqa_app/l10n/generated/app_localizations.dart';
import 'package:sadaqa_app/shared/widgets/primary_button.dart';

const _paymentMethods = ["card", "stripe", "cash"];

Future<bool?> showDepositSheet(BuildContext context) {
  return showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: true,
    builder: (context) => const _DepositSheetContent(),
  );
}

class _DepositSheetContent extends ConsumerStatefulWidget {
  const _DepositSheetContent();

  @override
  ConsumerState<_DepositSheetContent> createState() => _DepositSheetContentState();
}

class _DepositSheetContentState extends ConsumerState<_DepositSheetContent> {
  final _formKey = GlobalKey<FormState>();
  final _amountCtrl = TextEditingController();
  final _descriptionCtrl = TextEditingController();
  String _paymentMethod = _paymentMethods.first;

  @override
  void dispose() {
    _amountCtrl.dispose();
    _descriptionCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isSubmitting = ref.watch(walletViewModelProvider.select((state) => state.isSubmitting));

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
            Text(l10n.depositTitle, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: AppSpacing.lg),
            TextFormField(
              controller: _amountCtrl,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(labelText: l10n.amountLabel),
              validator: (value) {
                final amount = num.tryParse(value ?? "");
                if (value == null || value.isEmpty) return l10n.amountRequired;
                if (amount == null || amount <= 0) return l10n.amountInvalid;
                return null;
              },
            ),
            const SizedBox(height: AppSpacing.md),
            Text(l10n.paymentMethodLabel, style: Theme.of(context).textTheme.labelLarge),
            const SizedBox(height: AppSpacing.sm),
            Wrap(
              spacing: AppSpacing.sm,
              children: _paymentMethods
                  .map(
                    (method) => ChoiceChip(
                      label: Text(method),
                      selected: _paymentMethod == method,
                      onSelected: (_) => setState(() => _paymentMethod = method),
                    ),
                  )
                  .toList(),
            ),
            const SizedBox(height: AppSpacing.md),
            TextFormField(
              controller: _descriptionCtrl,
              decoration: InputDecoration(labelText: l10n.descriptionLabel),
            ),
            const SizedBox(height: AppSpacing.lg),
            PrimaryButton(buttonLabel: l10n.deposit, isLoading: isSubmitting, onPressed: () => _submit(context)),
          ],
        ),
      ),
    );
  }

  Future<void> _submit(BuildContext context) async {
    if (!_formKey.currentState!.validate()) return;

    final request = DepositRequest(
      amount: num.parse(_amountCtrl.text),
      paymentMethod: _paymentMethod,
      description: _descriptionCtrl.text.isEmpty ? null : _descriptionCtrl.text,
    );

    final success = await ref.read(walletViewModelProvider.notifier).deposit(request);
    if (context.mounted) Navigator.of(context).pop(success);
  }
}
