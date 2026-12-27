// Screen 31 – Thành viên và phân quyền.

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/shared/widgets/app_back_header.dart';
import 'package:gia_toc_so/shared/widgets/app_choices.dart';
import 'package:gia_toc_so/shared/widgets/app_page.dart';
import 'package:gia_toc_so/shared/widgets/app_search_field.dart';

import '../models/clan_account.dart';
import '../viewmodels/accounts_view_model.dart';
import 'widgets/account_card.dart';
import 'widgets/clan_role_labels.dart';
import 'widgets/pending_account_card.dart';

class AccountsView extends ConsumerStatefulWidget {
  const AccountsView({super.key, this.showPending = false});

  /// Mở sẵn danh sách chờ phê duyệt.
  final bool showPending;

  @override
  ConsumerState<AccountsView> createState() => _AccountsViewState();
}

class _AccountsViewState extends ConsumerState<AccountsView> {
  late bool _pending = widget.showPending;
  String _query = '';
  ClanRole? _role; // null là tất cả

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final accounts = ref.watch(accountsViewModelProvider);
    final pendingCount = ref.watch(pendingCountProvider);
    final found = [
      for (final account in accounts)
        if (account.pending == _pending &&
            account.name.toLowerCase().contains(_query) &&
            (_pending || _role == null || account.role == _role))
          account,
    ];
    return AppPage(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.md,
        children: [
          AppBackHeader(title: l10n.accountsTitle),
          AppSearchField(
            placeholder: l10n.accountSearchHint,
            onChanged: (value) =>
                setState(() => _query = value.trim().toLowerCase()),
          ),
          AppChoices(
            values: const [false, true],
            labelOf: (pending) => pending
                ? l10n.pendingAccounts(pendingCount)
                : l10n.activeAccounts(accounts.length - pendingCount),
            selected: _pending,
            layout: ChoiceLayout.equal,
            onSelected: (pending) => setState(() => _pending = pending),
          ),
          if (!_pending)
            AppChoices<ClanRole?>(
              values: const [null, ...ClanRole.values],
              labelOf: (role) => role?.label(l10n) ?? l10n.all,
              selected: _role,
              onSelected: (role) => setState(() => _role = role),
            ),
          if (found.isEmpty)
            Padding(
              padding: const EdgeInsets.all(AppSpacing.xxl),
              child: Text(
                _pending ? l10n.noPendingAccounts : l10n.accountNotFound,
                textAlign: TextAlign.center,
                style: context.textTheme.bodySmall,
              ),
            ),
          for (final account in found)
            if (account.pending)
              PendingAccountCard(account: account)
            else
              AccountCard(account: account),
          AppGap.vSm,
        ],
      ),
    );
  }
}
