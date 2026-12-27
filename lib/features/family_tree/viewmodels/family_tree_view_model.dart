import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gia_toc_so/features/clan/viewmodels/clans_view_model.dart';
import 'package:gia_toc_so/features/member/models/member.dart';
import 'package:gia_toc_so/features/member/viewmodels/members_view_model.dart';

/// Cách đang xem cây: gốc, bộ lọc, các nhánh thu gọn, người đang chọn.
class FamilyTreeState {
  const FamilyTreeState({
    this.rootId,
    this.branch = 0,
    this.lastGeneration = 0,
    this.collapsed = const {},
    this.selectedId,
  });

  /// Null là người đời cao nhất.
  final String? rootId;

  /// 0 là mọi chi.
  final int branch;

  /// Đời cuối cùng được hiện, 0 là hiện hết.
  final int lastGeneration;

  /// Id những người đang thu gọn con cháu.
  final Set<String> collapsed;

  /// Người được tô nổi và đưa vào giữa màn hình.
  final String? selectedId;

  FamilyTreeState copyWith({
    String? rootId,
    int? branch,
    int? lastGeneration,
    Set<String>? collapsed,
    String? selectedId,
  }) => FamilyTreeState(
    rootId: rootId ?? this.rootId,
    branch: branch ?? this.branch,
    lastGeneration: lastGeneration ?? this.lastGeneration,
    collapsed: collapsed ?? this.collapsed,
    selectedId: selectedId ?? this.selectedId,
  );
}

class FamilyTreeViewModel extends Notifier<FamilyTreeState> {
  /// Lúc đầu thu gọn các chi khác cho cây đỡ rộng.
  @override
  FamilyTreeState build() {
    ref.watch(clansViewModelProvider.select((state) => state.activeId));
    final me = ref.read(currentMemberProvider);
    return FamilyTreeState(
      selectedId: me?.id,
      collapsed: {
        if (me != null)
          for (final member in ref.read(membersViewModelProvider))
            if (member.branch != me.branch) member.id,
      },
    );
  }

  void setRoot(Member root) => state = state.copyWith(rootId: root.id);

  void setBranch(int branch) => state = state.copyWith(branch: branch);

  void setLastGeneration(int generation) =>
      state = state.copyWith(lastGeneration: generation);

  void toggle(Member member) => state = state.copyWith(
    selectedId: member.id,
    collapsed: state.collapsed.contains(member.id)
        ? state.collapsed.difference({member.id})
        : {...state.collapsed, member.id},
  );

  /// Hiện [member] trên cây: bỏ bộ lọc và mở các nhánh. Dâu, rể không có ô
  /// riêng thì chọn vợ/chồng của họ. Người chưa nối vào cây thì lấy làm gốc.
  void focus(Member member) {
    final members = ref.read(membersViewModelProvider);
    final root = rootCandidates(members).first;
    final shown = {
      root.id,
      root.spouseId,
      for (final person in members.descendantsOf(root)) person.id,
    };
    final target = [
      member.id,
      member.spouseId,
    ].where((id) => id != null && shown.contains(id)).firstOrNull;
    state = FamilyTreeState(
      rootId: target == null ? member.id : null,
      selectedId: target ?? member.id,
    );
  }
}

final familyTreeViewModelProvider =
    NotifierProvider<FamilyTreeViewModel, FamilyTreeState>(
      FamilyTreeViewModel.new,
    );

/// Người làm gốc: người đã chọn, hoặc người đời cao nhất có con.
final treeRootProvider = Provider<Member?>((ref) {
  final members = ref.watch(membersViewModelProvider);
  final rootId = ref.watch(
    familyTreeViewModelProvider.select((state) => state.rootId),
  );
  return members.byId(rootId) ?? rootCandidates(members).firstOrNull;
});

/// Những người có thể làm gốc: có con, đời cao trước. Vợ chồng cùng có con
/// chung thì chỉ lấy người chồng. Chưa ai có con thì lấy mọi người.
List<Member> rootCandidates(List<Member> members) {
  final sorted = [...members]
    ..sort((a, b) => a.generation.compareTo(b.generation));
  final parents = [
    for (final member in sorted)
      if (members.childrenOf(member).isNotEmpty &&
          (member.gender != Gender.female || member.spouseId == null))
        member,
  ];
  return parents.isEmpty ? sorted : parents;
}
