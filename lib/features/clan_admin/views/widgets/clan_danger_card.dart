import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_colors.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/features/clan/models/clan.dart';
import 'package:gia_toc_so/features/clan/viewmodels/clans_view_model.dart';
import 'package:gia_toc_so/features/clan/views/clan_select_view.dart';
import 'package:gia_toc_so/shared/widgets/app_card.dart';
import 'package:gia_toc_so/shared/widgets/app_dialogs.dart';
import 'package:gia_toc_so/shared/widgets/app_small_button.dart';
import 'package:material_ui/material_ui.dart' show Icons;

/// Rời khỏi hoặc xóa gia tộc.
class ClanDangerCard extends ConsumerWidget {
  const ClanDangerCard({super.key, required this.clan});

  final Clan clan;

  Future<void> _remove(
    BuildContext context,
    WidgetRef ref, {
    required String title,
    required String message,
    required String confirmLabel,
  }) async {
    final confirmed = await showConfirm(
      context,
      title: title,
      message: message,
      confirmLabel: confirmLabel,
      destructive: true,
    );
    if (!confirmed || !context.mounted) return;
    ref.read(clansViewModelProvider.notifier).remove(clan);
    context.pushAndClear(const ClanSelectView());
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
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
                  l10n.sensitiveArea,
                  style: context.textTheme.titleMedium!.copyWith(
                    color: AppColors.error,
                  ),
                ),
              ),
            ],
          ),
          AppSmallButton(
            label: l10n.leaveClan,
            onPressed: () => _remove(
              context,
              ref,
              title: l10n.leaveClanTitle(clan.name),
              message: l10n.leaveClanBody,
              confirmLabel: l10n.leaveClan,
            ),
          ),
          AppSmallButton(
            label: l10n.deleteClan,
            color: AppColors.error,
            onPressed: () => _remove(
              context,
              ref,
              title: l10n.deleteClanTitle(clan.name),
              message: l10n.deleteClanBody,
              confirmLabel: l10n.deleteClan,
            ),
          ),
        ],
      ),
    );
  }
}
