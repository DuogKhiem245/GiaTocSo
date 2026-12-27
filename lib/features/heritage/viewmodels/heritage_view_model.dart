import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gia_toc_so/features/clan/viewmodels/clans_view_model.dart';
import 'package:gia_toc_so/features/member/viewmodels/members_view_model.dart';
import 'package:gia_toc_so/features/settings/viewmodels/profile_view_model.dart';

import '../models/clan_history.dart';
import '../models/tribute.dart';
import '../repositories/heritage_repository.dart';

final _clanIdProvider = Provider(
  (ref) => ref.watch(clansViewModelProvider.select((state) => state.activeId)),
);

/// Nguồn gốc của gia tộc đang sử dụng, null nếu chưa ai viết.
final clanHistoryProvider = Provider(
  (ref) =>
      ref.read(heritageRepositoryProvider).history(ref.watch(_clanIdProvider)),
);

final ancestralHallsProvider = Provider(
  (ref) =>
      ref.read(heritageRepositoryProvider).halls(ref.watch(_clanIdProvider)),
);

final gravesProvider = Provider(
  (ref) =>
      ref.read(heritageRepositoryProvider).graves(ref.watch(_clanIdProvider)),
);

/// Các cột mốc lịch sử, xếp theo năm.
class MilestonesViewModel extends Notifier<List<Milestone>> {
  @override
  List<Milestone> build() => ref
      .read(heritageRepositoryProvider)
      .milestones(ref.watch(_clanIdProvider));

  void add(Milestone milestone) =>
      state = [...state, milestone]..sort((a, b) => a.year.compareTo(b.year));
}

final milestonesViewModelProvider =
    NotifierProvider<MilestonesViewModel, List<Milestone>>(
      MilestonesViewModel.new,
    );

/// Lời tưởng nhớ của con cháu, mới nhất ở trên.
class TributesViewModel extends Notifier<List<Tribute>> {
  @override
  List<Tribute> build() =>
      ref.read(heritageRepositoryProvider).tributes(ref.watch(_clanIdProvider));

  void send({required String memberId, required String text}) => state = [
    Tribute(
      memberId: memberId,
      authorId: ref.read(currentMemberProvider)?.id,
      author: ref.read(profileViewModelProvider).name,
      date: DateTime.now(),
      text: text,
    ),
    ...state,
  ];
}

final tributesViewModelProvider =
    NotifierProvider<TributesViewModel, List<Tribute>>(TributesViewModel.new);
