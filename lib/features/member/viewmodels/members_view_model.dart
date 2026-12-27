import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gia_toc_so/features/clan/viewmodels/clans_view_model.dart';

import '../models/member.dart';
import '../repositories/member_repository.dart';

/// Thành viên của gia tộc đang sử dụng.
class MembersViewModel extends Notifier<List<Member>> {
  @override
  List<Member> build() {
    final clanId = ref.watch(
      clansViewModelProvider.select((state) => state.activeId),
    );
    return ref.read(memberRepositoryProvider).members(clanId);
  }

  /// Thêm thành viên mới, hoặc thay thành viên cũ cùng id.
  void save(Member member) {
    final isNew = state.byId(member.id) == null;
    state = [
      for (final item in state)
        item.id == member.id ? member : _syncSpouse(item, member),
      if (isNew) member,
    ];
  }

  /// Giữ liên kết vợ chồng khớp ở cả hai phía sau khi lưu [saved].
  Member _syncSpouse(Member item, Member saved) {
    final isSpouse = item.id == saved.spouseId;
    final wasSpouse =
        item.spouseId != null &&
        (item.spouseId == saved.id || item.spouseId == saved.spouseId);
    if (!isSpouse && !wasSpouse) return item;
    return item.withLinks(
      fatherId: item.fatherId,
      motherId: item.motherId,
      spouseId: isSpouse ? saved.id : null,
    );
  }

  /// Xóa thành viên và gỡ mọi liên kết tới người đó.
  void remove(String id) {
    String? keep(String? link) => link == id ? null : link;
    state = [
      for (final item in state)
        if (item.id != id)
          item.withLinks(
            fatherId: keep(item.fatherId),
            motherId: keep(item.motherId),
            spouseId: keep(item.spouseId),
          ),
    ];
  }
}

final membersViewModelProvider =
    NotifierProvider<MembersViewModel, List<Member>>(MembersViewModel.new);

/// Thành viên là chính người dùng, null nếu chưa có trong gia tộc này.
final currentMemberProvider = Provider<Member?>(
  (ref) => ref
      .watch(membersViewModelProvider)
      .byId(ref.read(memberRepositoryProvider).currentMemberId),
);
