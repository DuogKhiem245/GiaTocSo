// Screen 32 – Mời thành viên bằng QR.

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_colors.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/shared/widgets/app_back_header.dart';
import 'package:gia_toc_so/shared/widgets/app_button.dart';
import 'package:gia_toc_so/shared/widgets/app_card.dart';
import 'package:gia_toc_so/shared/widgets/app_dialogs.dart';
import 'package:gia_toc_so/shared/widgets/app_empty_state.dart';
import 'package:gia_toc_so/shared/widgets/app_note.dart';
import 'package:gia_toc_so/shared/widgets/app_page.dart';
import 'package:gia_toc_so/shared/widgets/app_section_card.dart';
import 'package:gia_toc_so/shared/widgets/app_small_button.dart';
import 'package:material_ui/material_ui.dart' show Icons;

import '../viewmodels/invite_view_model.dart';
import 'widgets/invite_qr_card.dart';

class InviteView extends ConsumerStatefulWidget {
  const InviteView({super.key});

  @override
  ConsumerState<InviteView> createState() => _InviteViewState();
}

class _InviteViewState extends ConsumerState<InviteView> {
  /// Mã vừa sao chép, để đổi chữ trên nút.
  String? _copiedCode;

  Future<void> _copy(String code) async {
    await Clipboard.setData(ClipboardData(text: code));
    if (mounted) setState(() => _copiedCode = code);
  }

  Future<void> _confirm(String title, VoidCallback action) async {
    final l10n = context.l10n;
    final confirmed = await showConfirm(
      context,
      title: title,
      message: l10n.oldCodeInvalid,
      confirmLabel: l10n.confirm,
      destructive: true,
    );
    if (confirmed) action();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final invite = ref.watch(inviteViewModelProvider);
    final viewModel = ref.read(inviteViewModelProvider.notifier);
    return AppPage(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.lg,
        children: [
          AppBackHeader(title: l10n.inviteMembers),
          if (invite == null)
            AppCard(
              child: AppEmptyState(
                icon: Icons.link_off,
                title: l10n.codeRevokedTitle,
                body: l10n.codeRevokedBody,
                action: l10n.regenerateCode,
                onAction: viewModel.regenerate,
              ),
            )
          else ...[
            InviteQrCard(invite: invite),
            AppButton(
              label: _copiedCode == invite.code ? l10n.copied : l10n.copyCode,
              icon: _copiedCode == invite.code
                  ? Icons.check
                  : Icons.content_copy,
              onPressed: () => _copy(invite.code),
            ),
            Row(
              spacing: AppSpacing.sm,
              children: [
                Expanded(
                  child: AppSmallButton(
                    label: l10n.shareLink,
                    icon: Icons.share_outlined,
                    onPressed: () => showComingSoon(context),
                  ),
                ),
                Expanded(
                  child: AppSmallButton(
                    label: l10n.saveQr,
                    icon: Icons.download_outlined,
                    onPressed: () => showComingSoon(context),
                  ),
                ),
              ],
            ),
          ],
          AppNote(
            icon: Icons.verified_user_outlined,
            text: l10n.approvalNote,
            color: AppColors.success,
          ),
          if (invite != null)
            AppSectionCard(
              title: l10n.manageInvite,
              spacing: AppSpacing.md,
              children: [
                Row(
                  spacing: AppSpacing.sm,
                  children: [
                    Expanded(
                      child: AppSmallButton(
                        label: l10n.regenerateCode,
                        onPressed: () => _confirm(
                          l10n.regenerateTitle,
                          viewModel.regenerate,
                        ),
                      ),
                    ),
                    Expanded(
                      child: AppSmallButton(
                        label: l10n.revokeCode,
                        color: AppColors.error,
                        onPressed: () =>
                            _confirm(l10n.revokeTitle, viewModel.revoke),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          AppGap.vSm,
        ],
      ),
    );
  }
}
