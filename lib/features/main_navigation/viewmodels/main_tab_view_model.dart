import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gia_toc_so/features/clan/viewmodels/clans_view_model.dart';

/// Tab đang mở. Về Trang chủ khi đổi gia tộc hoặc rời khung chính.
class MainTabViewModel extends Notifier<int> {
  static const int familyTree = 1;

  @override
  int build() {
    ref.watch(clansViewModelProvider.select((state) => state.activeId));
    return 0;
  }

  void select(int index) => state = index;
}

final mainTabViewModelProvider =
    NotifierProvider.autoDispose<MainTabViewModel, int>(MainTabViewModel.new);
