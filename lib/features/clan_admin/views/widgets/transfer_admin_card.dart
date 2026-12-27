import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/shared/widgets/app_dialogs.dart';
import 'package:gia_toc_so/shared/widgets/app_section_card.dart';
import 'package:gia_toc_so/shared/widgets/app_sheets.dart';
import 'package:gia_toc_so/shared/widgets/app_small_button.dart';
import 'package:material_ui/material_ui.dart' show Icons;

import '../../viewmodels/accounts_view_model.dart';

/// Bàn giao quyền quản trị cho người khác.
class TransferAdminCard extends ConsumerWidget {
  const TransferAdminCard({super.key});

  Future<void> _transfer(BuildContext context, WidgetRef ref) async {
    final l10n = context.l10n;
    final others = [
      for (final account in ref.read(accountsViewModelProvider))
        if (!account.isYou && !account.pending) account,
    ];
    final receiver = await showOptions(
      context,
      title: others.isEmpty ? l10n.noReceiver : l10n.chooseReceiver,
      options: others,
      labelOf: (account) => account.name,
    );
    if (receiver == null || !context.mounted) return;
    final confirmed = await showConfirm(
      context,
      title: l10n.transferConfirmTitle,
      message: l10n.transferConfirmBody(receiver.name),
      confirmLabel: l10n.confirm,
      destructive: true,
    );
    if (!confirmed || !context.mounted) return;
    ref.read(accountsViewModelProvider.notifier).transferTo(receiver);
    // Bạn không còn là quản trị viên nên rời trang quản lý.
    Navigator.of(context).popUntil((route) => route.isFirst);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    return AppSectionCard(
      title: l10n.transferAdmin,
      spacing: AppSpacing.md,
      children: [
        Text(l10n.transferAdminBody, style: context.textTheme.bodyMedium),
        AppSmallButton(
          label: l10n.chooseReceiver,
          icon: Icons.swap_horiz,
          onPressed: () => _transfer(context, ref),
        ),
      ],
    );
  }
}
