import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/shared/widgets/app_small_button.dart';
import 'package:material_ui/material_ui.dart' show Icons;

import '../../models/clan_account.dart';
import '../../viewmodels/accounts_view_model.dart';

/// Phê duyệt hoặc từ chối một yêu cầu tham gia.
class ApprovalButtons extends ConsumerWidget {
  const ApprovalButtons({super.key, required this.account});

  final ClanAccount account;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final viewModel = ref.read(accountsViewModelProvider.notifier);
    return Row(
      spacing: AppSpacing.sm,
      children: [
        Expanded(
          child: AppSmallButton(
            label: l10n.approve,
            icon: Icons.check,
            filled: true,
            onPressed: () => viewModel.approve(account),
          ),
        ),
        Expanded(
          child: AppSmallButton(
            label: l10n.reject,
            icon: Icons.close,
            onPressed: () => viewModel.reject(account),
          ),
        ),
      ],
    );
  }
}
