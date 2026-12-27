import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gia_toc_so/features/clan/viewmodels/clans_view_model.dart';
import 'package:gia_toc_so/features/settings/viewmodels/profile_view_model.dart';

import '../models/clan_account.dart';
import '../repositories/clan_admin_repository.dart';

/// Các tài khoản của gia tộc đang sử dụng, gồm cả người đang chờ duyệt.
class AccountsViewModel extends Notifier<List<ClanAccount>> {
  @override
  List<ClanAccount> build() {
    final name = profileViewModelProvider.select((profile) => profile.name);
    // Đổi tên trong hồ sơ thì chỉ đổi tên, giữ nguyên các thay đổi khác.
    ref.listen(name, (_, name) {
      state = [
        for (final item in state) item.isYou ? item.copyWith(name: name) : item,
      ];
    });
    final clanId = ref.watch(
      clansViewModelProvider.select((state) => state.activeId),
    );
    return ref
        .read(clanAdminRepositoryProvider)
        .accounts(clanId, yourName: ref.read(name));
  }

  void _update(ClanAccount account) => state = [
    for (final item in state) item.id == account.id ? account : item,
  ];

  void approve(ClanAccount account) =>
      _update(account.copyWith(pending: false));

  void reject(ClanAccount account) => state = [
    for (final item in state)
      if (item.id != account.id) item,
  ];

  void setRole(ClanAccount account, ClanRole role) =>
      _update(account.copyWith(role: role));

  void linkMember(ClanAccount account, String memberId) =>
      _update(account.copyWith(memberId: memberId));

  /// Giao quyền quản trị cho [receiver], bạn trở lại thành viên thường.
  void transferTo(ClanAccount receiver) {
    state = [
      for (final item in state)
        if (item.id == receiver.id)
          item.role == ClanRole.leader
              ? item
              : item.copyWith(role: ClanRole.admin)
        else
          item.isYou ? item.copyWith(role: ClanRole.member) : item,
    ];
    final clan = ref.read(activeClanProvider);
    if (clan != null) {
      ref
          .read(clansViewModelProvider.notifier)
          .update(clan.copyWith(isAdmin: false));
    }
  }
}

final accountsViewModelProvider =
    NotifierProvider<AccountsViewModel, List<ClanAccount>>(
      AccountsViewModel.new,
    );

/// Số yêu cầu tham gia đang chờ duyệt.
final pendingCountProvider = Provider(
  (ref) => ref
      .watch(accountsViewModelProvider)
      .where((account) => account.pending)
      .length,
);
