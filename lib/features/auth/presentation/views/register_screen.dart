import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:sadaqa_app/core/enums/textfield_type.dart';
import 'package:sadaqa_app/core/network/api_error_mapper.dart';
import 'package:sadaqa_app/core/theme/app_spacing.dart';
import 'package:sadaqa_app/features/auth/presentation/viewmodels/register_viewmodel.dart';
import 'package:sadaqa_app/features/auth/presentation/widgets/auth_switch_link.dart';
import 'package:sadaqa_app/features/auth/presentation/widgets/auth_textfield.dart';
import 'package:sadaqa_app/l10n/generated/app_localizations.dart';
import 'package:sadaqa_app/shared/widgets/app_snackbar.dart';
import 'package:sadaqa_app/shared/widgets/primary_button.dart';

class RegisterScreen extends ConsumerStatefulWidget {
  const RegisterScreen({super.key});

  @override
  ConsumerState<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends ConsumerState<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  final _confirmPasswordCtrl = TextEditingController();

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    _confirmPasswordCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(registerViewModelProvider);

    ref.listen(registerViewModelProvider, (_, next) {
      if (next.isSuccess && context.mounted) {
        context.goNamed("home");
      }
      if (next.hasError && context.mounted) {
        AppSnackbar.showError(context, next.failure!.localized(context));
      }
    });

    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(l10n.registerTitle, style: Theme.of(context).textTheme.headlineLarge),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  l10n.registerSubtitle,
                  style: Theme.of(
                    context,
                  ).textTheme.bodyMedium?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant),
                ),
                const SizedBox(height: AppSpacing.xl),
                AuthTextfield(controller: _nameCtrl, label: l10n.nameLabel, textfieldType: TextfieldType.name),
                const SizedBox(height: AppSpacing.md),
                AuthTextfield(controller: _emailCtrl, label: l10n.emailLabel, textfieldType: TextfieldType.email),
                const SizedBox(height: AppSpacing.md),
                AuthTextfield(
                  controller: _passwordCtrl,
                  label: l10n.passwordLabel,
                  textfieldType: TextfieldType.password,
                ),
                const SizedBox(height: AppSpacing.md),
                AuthTextfield(
                  controller: _confirmPasswordCtrl,
                  label: l10n.confirmPasswordLabel,
                  textfieldType: TextfieldType.confirmPassword,
                  validator: (value) {
                    if (value != _passwordCtrl.text) return l10n.passwordsDoNotMatch;
                    return null;
                  },
                ),
                const SizedBox(height: AppSpacing.lg),
                PrimaryButton(
                  buttonLabel: l10n.registerButton,
                  isLoading: state.isLoading,
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      ref
                          .read(registerViewModelProvider.notifier)
                          .register(
                            name: _nameCtrl.text.trim(),
                            email: _emailCtrl.text.trim(),
                            password: _passwordCtrl.text,
                            passwordConfirmation: _confirmPasswordCtrl.text,
                          );
                    }
                  },
                ),
                const SizedBox(height: AppSpacing.md),
                Center(
                  child: AuthSwitchLink(
                    promptText: l10n.haveAccountQuestion,
                    linkText: l10n.loginLink,
                    targetRouteName: "login",
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
