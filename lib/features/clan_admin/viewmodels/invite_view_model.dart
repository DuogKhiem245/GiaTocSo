import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gia_toc_so/features/clan/viewmodels/clans_view_model.dart';

/// Mã mời và hạn dùng, null là chưa có hoặc đã thu hồi.
typedef Invite = ({String code, DateTime expiresAt});

// TODO: lấy, tạo và thu hồi mã qua API. Mã tạo ở đây chưa dùng để tham gia
// được, trừ mã mẫu của gia tộc "duong".
class InviteViewModel extends Notifier<Invite?> {
  @override
  Invite? build() {
    final clanId = ref.watch(
      clansViewModelProvider.select((state) => state.activeId),
    );
    return clanId == 'duong' ? _invite('DUONG-TG-2026') : _invite(_newCode());
  }

  void regenerate() => state = _invite(_newCode());

  void revoke() => state = null;

  static Invite _invite(String code) =>
      (code: code, expiresAt: DateTime.now().add(const Duration(days: 7)));

  /// Tám ký tự ngẫu nhiên, bỏ các ký tự dễ nhìn nhầm: 0 O 1 I.
  static String _newCode() {
    const letters = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';
    final random = Random.secure();
    String part() =>
        [for (var i = 0; i < 4; i++) letters[random.nextInt(letters.length)]]
            .join();
    return '${part()}-${part()}';
  }
}

final inviteViewModelProvider = NotifierProvider<InviteViewModel, Invite?>(
  InviteViewModel.new,
);
