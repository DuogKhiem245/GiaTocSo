// Screen 36 – Bảo mật và quyền riêng tư.

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/shared/widgets/app_back_header.dart';
import 'package:gia_toc_so/shared/widgets/app_dialogs.dart';
import 'package:gia_toc_so/shared/widgets/app_list_group.dart';
import 'package:gia_toc_so/shared/widgets/app_page.dart';
import 'package:material_ui/material_ui.dart' show Icons;

import '../models/app_settings.dart';
import '../viewmodels/settings_view_model.dart';
import 'widgets/delete_account_card.dart';
import 'widgets/settings_switch.dart';

class SecurityView extends ConsumerWidget {
  const SecurityView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final settings = ref.watch(settingsViewModelProvider);
    void later() => showComingSoon(context);
    Future<bool> confirmChange() => showConfirm(
      context,
      title: l10n.securityChangeTitle,
      message: l10n.securityChangeBody,
      confirmLabel: l10n.ok,
    );
    return AppPage(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.lg,
        children: [
          AppBackHeader(title: l10n.securityAndPrivacy),
          AppListGroup(
            title: l10n.accountSecurity,
            children: [
              AppListTile(
                icon: Icons.lock_outline,
                label: l10n.changePassword,
                subtitle: l10n.changePasswordBody,
                onPressed: later,
              ),
              SettingsSwitch(
                AppToggle.twoStep,
                icon: Icons.verified_user_outlined,
                label: l10n.twoStep,
                subtitle: l10n.twoStepBody,
                confirm: confirmChange,
              ),
              SettingsSwitch(
                AppToggle.biometric,
                icon: Icons.fingerprint,
                label: l10n.biometric,
                subtitle: l10n.biometricBody,
                confirm: confirmChange,
              ),
              AppListTile(
                icon: Icons.devices,
                label: l10n.signedInDevices,
                subtitle: l10n.signedInDevicesBody(2),
                onPressed: later,
              ),
            ],
          ),
          AppListGroup(
            title: l10n.privacy,
            children: [
              SettingsSwitch(
                AppToggle.showBirthday,
                icon: Icons.cake_outlined,
                label: l10n.showBirthday,
                subtitle: l10n.showBirthdayBody,
              ),
              SettingsSwitch(
                AppToggle.showContact,
                icon: Icons.contact_phone_outlined,
                label: l10n.showContact,
                subtitle: l10n.showContactBody,
              ),
              SettingsSwitch(
                AppToggle.showAddress,
                icon: Icons.home_outlined,
                label: l10n.showAddress,
                subtitle: l10n.showAddressBody,
              ),
              AppSelectTile(
                icon: Icons.visibility_outlined,
                label: l10n.profileVisibility,
                subtitle: l10n.profileVisibilityBody,
                value: settings.enabled.contains(AppToggle.adminOnlyProfile),
                options: const [false, true],
                labelOf: (adminOnly) =>
                    adminOnly ? l10n.audienceAdmins : l10n.withinClan,
                onChanged: (adminOnly) => ref
                    .read(settingsViewModelProvider.notifier)
                    .setToggle(AppToggle.adminOnlyProfile, adminOnly),
              ),
            ],
          ),
          AppListGroup(
            title: l10n.personalData,
            children: [
              AppListTile(
                icon: Icons.download_outlined,
                label: l10n.downloadMyData,
                onPressed: later,
              ),
              AppListTile(
                icon: Icons.key_outlined,
                label: l10n.manageDataAccess,
                onPressed: later,
              ),
              AppListTile(
                icon: Icons.privacy_tip_outlined,
                label: l10n.privacyPolicy,
                onPressed: later,
              ),
            ],
          ),
          const DeleteAccountCard(),
          AppGap.vSm,
        ],
      ),
    );
  }
}
