import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_colors.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/shared/widgets/app_card.dart';
import 'package:gia_toc_so/shared/widgets/app_dialogs.dart';
import 'package:gia_toc_so/shared/widgets/app_small_button.dart';
import 'package:material_ui/material_ui.dart' show Icons;

import '../../models/member.dart';
import '../../viewmodels/members_view_model.dart';

/// Cảnh báo và nút xóa thành viên khỏi gia phả.
class DeleteMemberCard extends ConsumerWidget {
  const DeleteMemberCard({super.key, required this.member});

  final Member member;

  Future<void> _delete(BuildContext context, WidgetRef ref) async {
    final l10n = context.l10n;
    final confirmed = await showConfirm(
      context,
      title: l10n.deleteMemberTitle(member.name),
      message: l10n.deleteMemberWarning,
      confirmLabel: l10n.deleteMember,
      destructive: true,
    );
    if (!confirmed || !context.mounted) return;
    ref.read(membersViewModelProvider.notifier).remove(member.id);
    // Đóng form và trang hồ sơ của người vừa xóa.
    Navigator.of(context)
      ..pop()
      ..pop();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final text = context.textTheme;
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.md,
        children: [
          Row(
            spacing: AppSpacing.sm,
            children: [
              const Icon(
                Icons.warning_amber_rounded,
                size: 20,
                color: AppColors.error,
              ),
              Expanded(
                child: Text(
                  l10n.dangerZone,
                  style: text.labelLarge!.copyWith(color: AppColors.error),
                ),
              ),
            ],
          ),
          Text(l10n.deleteMemberBody, style: text.bodySmall),
          AppSmallButton(
            label: l10n.deleteMember,
            icon: Icons.delete_outline,
            color: AppColors.error,
            onPressed: () => _delete(context, ref),
          ),
        ],
      ),
    );
  }
}
