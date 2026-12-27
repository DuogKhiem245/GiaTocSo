import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/shared/widgets/app_button.dart';
import 'package:gia_toc_so/shared/widgets/app_dialogs.dart';
import 'package:gia_toc_so/shared/widgets/app_radio_card.dart';

import '../../models/clan_account.dart';
import '../../viewmodels/accounts_view_model.dart';
import 'clan_role_labels.dart';

/// Chọn vai trò mới cho một tài khoản, nằm trong bảng trượt.
class ChangeRoleForm extends ConsumerStatefulWidget {
  const ChangeRoleForm({super.key, required this.account});

  final ClanAccount account;

  @override
  ConsumerState<ChangeRoleForm> createState() => _ChangeRoleFormState();
}

class _ChangeRoleFormState extends ConsumerState<ChangeRoleForm> {
  late ClanRole _role = widget.account.role;

  Future<void> _save() async {
    final l10n = context.l10n;
    if (_role != widget.account.role) {
      final confirmed = await showConfirm(
        context,
        title: l10n.changeRoleTitle,
        message: l10n.changeRoleBody,
        confirmLabel: l10n.confirm,
      );
      if (!confirmed || !mounted) return;
      ref
          .read(accountsViewModelProvider.notifier)
          .setRole(widget.account, _role);
    }
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.md,
      children: [
        Text(widget.account.name, style: context.textTheme.labelLarge),
        for (final role in ClanRole.values)
          AppRadioCard(
            title: role.label(l10n),
            body: role.description(l10n),
            selected: role == _role,
            onPressed: () => setState(() => _role = role),
          ),
        AppButton(label: l10n.updateRole, onPressed: _save),
      ],
    );
  }
}
