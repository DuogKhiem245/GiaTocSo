import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gia_toc_so/core/constants/assets_path.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_radius.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/core/utils/date_utils.dart';
import 'package:gia_toc_so/features/clan/viewmodels/clans_view_model.dart';
import 'package:gia_toc_so/shared/widgets/app_card.dart';
import 'package:gia_toc_so/shared/widgets/avatar_widget.dart';
import 'package:material_ui/material_ui.dart' show Icons;

import '../../viewmodels/invite_view_model.dart';
import 'qr_code.dart';

/// Gia huy, mã QR, mã mời và hạn dùng.
class InviteQrCard extends ConsumerWidget {
  const InviteQrCard({super.key, required this.invite});

  final Invite invite;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final text = context.textTheme;
    final colors = context.colorScheme;
    final expires = invite.expiresAt;
    return AppCard(
      padding: AppSpacing.xl,
      child: Column(
        spacing: AppSpacing.md,
        children: [
          const AvatarWidget(asset: AppAssets.clanCrest, size: 56),
          Column(
            children: [
              Text(
                ref.watch(activeClanProvider)?.name ?? '',
                textAlign: TextAlign.center,
                style: text.titleLarge,
              ),
              Text(
                l10n.scanToJoin,
                textAlign: TextAlign.center,
                style: text.bodySmall,
              ),
            ],
          ),
          QrCode(data: invite.code, size: 230),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(AppSpacing.md),
            decoration: BoxDecoration(
              color: context.theme.scaffoldBackgroundColor,
              borderRadius: AppRadius.mdAll,
              border: Border.all(color: colors.outline),
            ),
            child: Column(
              children: [
                Text(l10n.inviteCode, style: text.bodySmall),
                Text(
                  invite.code,
                  textAlign: TextAlign.center,
                  style: text.titleLarge!.copyWith(
                    color: context.highlightColor,
                  ),
                ),
              ],
            ),
          ),
          Row(
            mainAxisSize: MainAxisSize.min,
            spacing: AppSpacing.xs,
            children: [
              Icon(Icons.schedule, size: 16, color: colors.onSurfaceVariant),
              Flexible(
                child: Text(
                  l10n.validUntil(expires.dmy, expires.daysLeft),
                  style: text.bodySmall,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
