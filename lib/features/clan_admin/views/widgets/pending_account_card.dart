import 'package:flutter/widgets.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/shared/widgets/app_card.dart';

import '../../models/clan_account.dart';
import 'account_header.dart';
import 'approval_buttons.dart';

/// Yêu cầu tham gia: lời nhắn và nút phê duyệt, từ chối.
class PendingAccountCard extends StatelessWidget {
  const PendingAccountCard({super.key, required this.account});

  final ClanAccount account;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.md,
        children: [
          AccountHeader(
            account: account,
            subtitle: l10n.joinRequest,
            badge: l10n.pendingApproval,
          ),
          if (account.message.isNotEmpty)
            Text('“${account.message}”', style: context.textTheme.bodyMedium),
          ApprovalButtons(account: account),
        ],
      ),
    );
  }
}
