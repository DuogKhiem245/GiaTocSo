import 'package:flutter/widgets.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_colors.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/shared/widgets/app_card.dart';
import 'package:gia_toc_so/shared/widgets/app_dialogs.dart';
import 'package:gia_toc_so/shared/widgets/app_small_button.dart';
import 'package:material_ui/material_ui.dart' show Icons;

/// Giải thích hậu quả và nút yêu cầu xóa tài khoản.
class DeleteAccountCard extends StatelessWidget {
  const DeleteAccountCard({super.key});

  Future<void> _request(BuildContext context) async {
    final l10n = context.l10n;
    final confirmed = await showConfirm(
      context,
      title: l10n.requestDeleteAccount,
      message: l10n.deleteAccountBody,
      confirmLabel: l10n.deleteAccount,
      destructive: true,
    );
    // TODO: gọi API yêu cầu xóa tài khoản.
    if (confirmed && context.mounted) await showComingSoon(context);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final text = context.textTheme;
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.md,
        children: [
          Text(
            l10n.deleteAccount,
            style: text.titleMedium!.copyWith(color: AppColors.error),
          ),
          Text(l10n.deleteAccountBody, style: text.bodySmall),
          AppSmallButton(
            label: l10n.requestDeleteAccount,
            icon: Icons.delete_outline,
            color: AppColors.error,
            onPressed: () => _request(context),
          ),
        ],
      ),
    );
  }
}
