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

  /// Thay thông tin của một gia tộc.
  void update(Clan clan) => state = (
    clans: [for (final item in state.clans) item.id == clan.id ? clan : item],
    activeId: state.activeId,
  );

  /// Rời hoặc xóa một gia tộc, chuyển sang gia tộc còn lại đầu tiên.
  void remove(Clan clan) {
    final clans = [
      for (final item in state.clans)
        if (item.id != clan.id) item,
    ];
    state = (clans: clans, activeId: clans.firstOrNull?.id);
  }
}

final clansViewModelProvider =
    NotifierProvider<ClansViewModel, ({List<Clan> clans, String? activeId})>(
      ClansViewModel.new,
    );

/// Gia tộc đang sử dụng, null nếu chưa tham gia gia tộc nào.
final activeClanProvider = Provider<Clan?>((ref) {
  final (:clans, :activeId) = ref.watch(clansViewModelProvider);
  return clans.where((clan) => clan.id == activeId).firstOrNull;
});
