import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:sadaqa_app/core/enums/textfield_type.dart';
import 'package:sadaqa_app/core/network/api_error_mapper.dart';
import 'package:sadaqa_app/core/theme/app_spacing.dart';
import 'package:sadaqa_app/features/auth/presentation/viewmodels/login_viewmodel.dart';
import 'package:sadaqa_app/features/auth/presentation/widgets/auth_switch_link.dart';
import 'package:sadaqa_app/features/auth/presentation/widgets/auth_textfield.dart';
import 'package:sadaqa_app/l10n/generated/app_localizations.dart';
import 'package:sadaqa_app/shared/widgets/app_snackbar.dart';
import 'package:sadaqa_app/shared/widgets/primary_button.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(loginViewModelProvider);

    ref.listen(loginViewModelProvider, (_, next) {
      if (next.isSuccess && context.mounted) {
        context.goNamed("home");
      }
      if (next.hasError && context.mounted) {
        AppSnackbar.showError(context, next.failure!.localized(context));
      }
    });

    return Scaffold(
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: AppSpacing.xxl),
                Text(l10n.loginTitle, textAlign: TextAlign.center, style: Theme.of(context).textTheme.headlineLarge),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  l10n.loginSubtitle,
                  textAlign: TextAlign.center,
                  style: Theme.of(
                    context,
                  ).textTheme.bodyMedium?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant),
                ),
                const SizedBox(height: AppSpacing.xl),
                AuthTextfield(controller: _emailCtrl, label: l10n.emailLabel, textfieldType: TextfieldType.email),
                const SizedBox(height: AppSpacing.md),
                AuthTextfield(
                  controller: _passwordCtrl,
                  label: l10n.passwordLabel,
                  textfieldType: TextfieldType.password,
                ),
                const SizedBox(height: AppSpacing.sm),
                Align(alignment: Alignment.centerRight, child: Text(l10n.forgotPassword)),
                const SizedBox(height: AppSpacing.lg),
                PrimaryButton(
                  buttonLabel: l10n.loginButton,
                  isLoading: state.isLoading,
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      ref.read(loginViewModelProvider.notifier).login(_emailCtrl.text.trim(), _passwordCtrl.text);
                    }
                  },
                ),
                const SizedBox(height: AppSpacing.md),
                Center(
                  child: AuthSwitchLink(
                    promptText: l10n.noAccountQuestion,
                    linkText: l10n.registerLink,
                    targetRouteName: "signup",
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
