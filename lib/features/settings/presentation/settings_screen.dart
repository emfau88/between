import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/l10n/app_localizations.dart';
import '../../../app/locale/app_locale_controller.dart';
import '../../../app/router/app_router.dart';
import '../../../app/startup/startup_flow.dart';
import '../../../app/theme/app_colors.dart';
import '../../../core/notifications/notification_opt_in_provider.dart';
import '../../../shared/widgets/app_scaffold.dart';
import '../../../shared/widgets/primary_button.dart';
import '../domain/settings_repository_provider.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;

    return AppScaffold(
      title: l10n.settingsTitle,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back_ios_new),
        onPressed: () {
          if (context.canPop()) {
            context.pop();
          } else {
            context.goNamed(AppRoute.home.name);
          }
        },
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.settingsBody, style: Theme.of(context).textTheme.bodyLarge),
          const SizedBox(height: 24),
          PrimaryButton(
            label: l10n.selectGerman,
            onPressed: () => ref
                .read(appLocaleProvider.notifier)
                .setLocale(const Locale('de')),
          ),
          const SizedBox(height: 12),
          PrimaryButton(
            label: l10n.selectEnglish,
            onPressed: () => ref
                .read(appLocaleProvider.notifier)
                .setLocale(const Locale('en')),
          ),
          const SizedBox(height: 12),
          PrimaryButton(
            label: l10n.legalTitle,
            onPressed: () => context.goNamed(AppRoute.legal.name),
          ),
          const SizedBox(height: 24),
          const _NotificationOptInTile(),
          if (kDebugMode) ...[
            const SizedBox(height: 8),
            const SizedBox(height: 16),
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton(
                onPressed: () async {
                  await ref
                      .read(settingsRepositoryProvider)
                      .resetOnboardingForTesting();
                  ref.invalidate(disclaimerAcceptanceProvider);
                  ref.invalidate(onboardingCompletionProvider);

                  if (context.mounted) {
                    context.goNamed(AppRoute.onboardingIntro.name);
                  }
                },
                child: Text(l10n.settingsResetOnboardingLabel),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _NotificationOptInTile extends ConsumerWidget {
  const _NotificationOptInTile();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDe = Localizations.localeOf(context).languageCode == 'de';
    final optIn = ref.watch(notificationOptInProvider);

    return SwitchListTile(
      value: optIn,
      contentPadding: EdgeInsets.zero,
      title: Text(
        isDe ? 'Verlaufs-Check-Erinnerung' : 'Follow-up check reminder',
        style: Theme.of(context).textTheme.titleMedium?.copyWith(
          color: AppColors.textPrimary,
        ),
      ),
      subtitle: Text(
        isDe
            ? 'Erinnert dich ein paar Tage nach einem Scan an einen kurzen Verlaufs-Check.'
            : 'Reminds you a few days after a scan to run a quick follow-up check.',
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
          color: AppColors.textSecondary,
        ),
      ),
      activeThumbColor: AppColors.primaryAccent,
      onChanged: (enabled) async {
        final succeeded = await ref
            .read(notificationOptInProvider.notifier)
            .setOptIn(enabled);

        if (enabled && !succeeded && context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                isDe
                    ? 'Benachrichtigungen sind in den System-Einstellungen deaktiviert.'
                    : 'Notifications are disabled in your system settings.',
              ),
            ),
          );
        }
      },
    );
  }
}
