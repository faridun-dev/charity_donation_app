import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sadaqa_app/core/config/locale_provider.dart';
import 'package:sadaqa_app/core/theme/app_spacing.dart';
import 'package:sadaqa_app/core/utils/name_initials.dart';
import 'package:sadaqa_app/features/auth/presentation/viewmodels/session_viewmodel.dart';
import 'package:sadaqa_app/features/profile/presentation/viewmodels/profile_viewmodel.dart';
import 'package:sadaqa_app/l10n/generated/app_localizations.dart';
import 'package:sadaqa_app/shared/widgets/app_card.dart';
import 'package:sadaqa_app/shared/widgets/primary_button.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final session = ref.watch(sessionViewModelProvider);
    final profileState = ref.watch(profileViewModelProvider);
    final locale = ref.watch(localeProvider);
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.profileTitle)),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.md),
        children: [
          AppCard(
            child: Row(
              children: [
                CircleAvatar(
                  radius: 28,
                  backgroundColor: colorScheme.primaryContainer,
                  child: Text(
                    initialsOf(session.user?.name),
                    style: TextStyle(color: colorScheme.onPrimaryContainer, fontWeight: FontWeight.w600),
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(session.user?.name ?? "", style: Theme.of(context).textTheme.titleMedium),
                      Text(
                        session.user?.email ?? "",
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: colorScheme.onSurfaceVariant),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          Text(l10n.languageLabel, style: Theme.of(context).textTheme.titleSmall),
          const SizedBox(height: AppSpacing.sm),
          SegmentedButton<Locale>(
            segments: const [
              ButtonSegment(value: Locale("ru"), label: Text("Русский")),
              ButtonSegment(value: Locale("en"), label: Text("English")),
            ],
            selected: {locale},
            onSelectionChanged: (selection) => ref.read(localeProvider.notifier).setLocale(selection.first),
          ),
          const SizedBox(height: AppSpacing.xl),
          PrimaryButton(
            buttonLabel: l10n.logoutButton,
            variant: AppButtonVariant.secondary,
            icon: Icons.logout_rounded,
            isLoading: profileState.isLoggingOut,
            onPressed: () => _confirmLogout(context, ref),
          ),
        ],
      ),
    );
  }

  Future<void> _confirmLogout(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.logoutConfirmTitle),
        content: Text(l10n.logoutConfirmMessage),
        actions: [
          TextButton(onPressed: () => Navigator.of(dialogContext).pop(false), child: Text(l10n.cancel)),
          FilledButton(onPressed: () => Navigator.of(dialogContext).pop(true), child: Text(l10n.logoutButton)),
        ],
      ),
    );

    if (confirmed == true) {
      await ref.read(profileViewModelProvider.notifier).logout();
    }
  }
}
