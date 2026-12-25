import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/shared/widgets/app_button.dart';
import 'package:gia_toc_so/shared/widgets/app_card.dart';
import 'package:gia_toc_so/shared/widgets/app_text_field.dart';
import 'package:material_ui/material_ui.dart' show Icons;

import '../../models/clan.dart';
import 'clan_summary.dart';

/// Gia tộc tìm thấy và lời nhắn gửi quản trị viên.
class JoinRequestCard extends StatelessWidget {
  const JoinRequestCard({
    super.key,
    required this.clan,
    required this.message,
    required this.requested,
    required this.onSend,
  });

  final Clan clan;
  final TextEditingController message;

  /// Đã gửi yêu cầu thì ẩn phần nhập lời nhắn.
  final bool requested;
  final VoidCallback onSend;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.lg,
        children: [
          ClanSummary(clan: clan, crestSize: 64, showHometown: true),
          if (!requested) ...[
            Container(height: 1, color: context.colorScheme.outline),
            AppTextField(
              label: l10n.messageToAdmin,
              placeholder: l10n.messageToAdminHint,
              controller: message,
              textCapitalization: TextCapitalization.sentences,
              maxLines: 2,
            ),
            AppButton(
              label: l10n.sendJoinRequest,
              icon: Icons.send_outlined,
              onPressed: onSend,
            ),
          ],
        ],
      ),
    );
  }
}
