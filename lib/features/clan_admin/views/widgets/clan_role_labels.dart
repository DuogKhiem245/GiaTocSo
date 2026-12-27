import 'package:gia_toc_so/l10n/app_localizations.dart';

import '../../models/clan_account.dart';

extension ClanRoleLabels on ClanRole {
  String label(AppLocalizations l10n) => switch (this) {
    ClanRole.leader => l10n.roleLeader,
    ClanRole.admin => l10n.roleAdmin,
    ClanRole.member => l10n.roleMember,
  };

  /// Những việc vai trò này được làm.
  String description(AppLocalizations l10n) => switch (this) {
    ClanRole.leader => l10n.roleLeaderBody,
    ClanRole.admin => l10n.roleAdminBody,
    ClanRole.member => l10n.roleMemberBody,
  };
}
