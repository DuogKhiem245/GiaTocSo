import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/clan.dart';
import '../repositories/clan_repository.dart';

/// Danh sách gia tộc đã tham gia và gia tộc đang sử dụng.
class ClansViewModel extends Notifier<({List<Clan> clans, String? activeId})> {
  @override
  ({List<Clan> clans, String? activeId}) build() {
    final clans = ref.read(clanRepositoryProvider).joinedClans();
    return (clans: clans, activeId: clans.firstOrNull?.id);
  }

  void select(Clan clan) => state = (clans: state.clans, activeId: clan.id);

  /// Tạo gia tộc mới, người tạo là quản trị viên.
  void create({required String name, required String hometown}) {
    final clan = Clan(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      name: name.trim(),
      hometown: hometown.trim(),
      isAdmin: true,
    );
    state = (clans: [...state.clans, clan], activeId: clan.id);
  }
}

final clansViewModelProvider =
    NotifierProvider<ClansViewModel, ({List<Clan> clans, String? activeId})>(
      ClansViewModel.new,
    );
