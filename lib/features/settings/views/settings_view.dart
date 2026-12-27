// Screen 35 – Cài đặt.

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/shared/widgets/app_back_header.dart';
import 'package:gia_toc_so/shared/widgets/app_dialogs.dart';
import 'package:gia_toc_so/shared/widgets/app_list_group.dart';
import 'package:gia_toc_so/shared/widgets/app_page.dart';
import 'package:gia_toc_so/shared/widgets/app_sheets.dart';
import 'package:material_ui/material_ui.dart' show Icons, ThemeMode;
import 'package:package_info_plus/package_info_plus.dart';

import '../models/app_settings.dart';
import '../viewmodels/settings_view_model.dart';
import 'widgets/settings_switch.dart';

class SettingsView extends ConsumerWidget {
  const SettingsView({super.key});

  static final _packageInfo = PackageInfo.fromPlatform();

  Future<void> _sendFeedback(BuildContext context) async {
    final l10n = context.l10n;
    final message = await showTextSheet(
      context,
      title: l10n.sendFeedback,
      label: l10n.feedbackLabel,
      hint: l10n.feedbackHint,
      buttonLabel: l10n.feedbackSubmit,
      maxLines: 4,
    );
    // TODO: gọi API gửi góp ý.
    if (message != null && context.mounted) await showComingSoon(context);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final settings = ref.watch(settingsViewModelProvider);
    final viewModel = ref.read(settingsViewModelProvider.notifier);
    void later() => showComingSoon(context);
    return AppPage(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.lg,
        children: [
          AppBackHeader(title: l10n.settings),
          AppListGroup(
            title: l10n.appearance,
            children: [
              AppSelectTile(
                icon: Icons.contrast,
                label: l10n.displayMode,
                value: settings.themeMode,
                options: ThemeMode.values,
                labelOf: (mode) => switch (mode) {
                  ThemeMode.system => l10n.followSystem,
                  ThemeMode.light => l10n.themeLight,
                  ThemeMode.dark => l10n.themeDark,
                },
                onChanged: viewModel.setThemeMode,
              ),
              AppSelectTile(
                icon: Icons.format_size,
                label: l10n.textSize,
                value: settings.textSize,
                options: AppTextSize.values,
                labelOf: (size) => switch (size) {
                  AppTextSize.normal => l10n.textSizeNormal,
                  AppTextSize.large => l10n.textSizeLarge,
                  AppTextSize.extraLarge => l10n.textSizeExtraLarge,
                },
                onChanged: viewModel.setTextSize,
              ),
              AppSelectTile(
                icon: Icons.language,
                label: l10n.language,
                value: settings.language,
                options: AppLanguage.values,
                labelOf: (language) => switch (language) {
                  AppLanguage.system => l10n.followSystem,
                  AppLanguage.vietnamese => 'Tiếng Việt',
                  AppLanguage.english => 'English',
                },
                onChanged: viewModel.setLanguage,
              ),
            ],
          ),
          AppListGroup(
            title: l10n.calendarAndNotices,
            children: [
              SettingsSwitch(
                AppToggle.showLunar,
                icon: Icons.nightlight_outlined,
                label: l10n.showLunar,
              ),
              SettingsSwitch(
                AppToggle.remindAnniversary,
                icon: Icons.local_florist_outlined,
                label: l10n.remindAnniversary,
              ),
              SettingsSwitch(
                AppToggle.remindBirthday,
                icon: Icons.cake_outlined,
                label: l10n.remindBirthday,
              ),
              SettingsSwitch(
                AppToggle.remindEvent,
                icon: Icons.event_outlined,
                label: l10n.remindEvent,
              ),
              SettingsSwitch(
                AppToggle.activityNotice,
                icon: Icons.notifications_none,
                label: l10n.activityNotice,
              ),
            ],
          ),
          AppListGroup(
            title: l10n.data,
            children: [
              AppListTile(
                icon: Icons.sync,
                label: l10n.syncData,
                value: l10n.syncNow,
                onPressed: later,
              ),
              AppListTile(
                icon: Icons.history,
                label: l10n.lastSync,
                value: l10n.neverSynced,
              ),
              AppListTile(
                icon: Icons.cleaning_services_outlined,
                label: l10n.manageCache,
                onPressed: later,
              ),
            ],
          ),
          AppListGroup(
            title: l10n.information,
            children: [
              FutureBuilder(
                future: _packageInfo,
                builder: (context, info) => AppListTile(
                  icon: Icons.info_outline,
                  label: l10n.appVersion,
                  value: info.hasData ? 'v${info.data!.version}' : '',
                ),
              ),
              AppListTile(
                icon: Icons.description_outlined,
                label: l10n.termsOfUse,
                onPressed: later,
              ),
              AppListTile(
                icon: Icons.privacy_tip_outlined,
                label: l10n.privacyPolicy,
                onPressed: later,
              ),
              AppListTile(
                icon: Icons.feedback_outlined,
                label: l10n.sendFeedback,
                onPressed: () => _sendFeedback(context),
              ),
            ],
          ),
          AppGap.vSm,
        ],
      ),
    );
  }
}
