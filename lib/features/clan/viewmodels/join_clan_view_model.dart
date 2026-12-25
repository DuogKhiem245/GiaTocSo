import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/clan.dart';
import '../repositories/clan_repository.dart';

enum JoinClanStatus { idle, notFound, found, requested }

/// Tìm gia tộc theo mã mời và gửi yêu cầu tham gia.
class JoinClanViewModel
    extends Notifier<({JoinClanStatus status, Clan? clan})> {
  @override
  ({JoinClanStatus status, Clan? clan}) build() =>
      (status: JoinClanStatus.idle, clan: null);

  Future<void> search(String code) async {
    final clan = await ref.read(clanRepositoryProvider).findByInviteCode(code);
    if (!ref.mounted) return;
    state = (
      status: clan == null ? JoinClanStatus.notFound : JoinClanStatus.found,
      clan: clan,
    );
  }

  Future<void> sendRequest(String message) async {
    final clan = state.clan!;
    await ref.read(clanRepositoryProvider).sendJoinRequest(clan, message);
    if (!ref.mounted) return;
    state = (status: JoinClanStatus.requested, clan: clan);
  }
}

final joinClanViewModelProvider =
    NotifierProvider.autoDispose<
      JoinClanViewModel,
      ({JoinClanStatus status, Clan? clan})
    >(JoinClanViewModel.new);
