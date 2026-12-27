import 'package:gia_toc_so/l10n/app_localizations.dart';

import '../../models/member.dart';

extension MemberLabels on Member {
  /// "1920 – 1998", "1955 – nay".
  String lifeSpan(AppLocalizations l10n) {
    final end = deceased ? '${deathYear ?? '?'}' : l10n.untilNow;
    return '${birthYear ?? '?'} – $end';
  }

  /// "Đời thứ 5 · Chi 1"
  String place(AppLocalizations l10n) =>
      l10n.generationBranch(generation, branch);

  /// "Dương Minh An (Đời 6)"
  String nameWithGeneration(AppLocalizations l10n) =>
      '$name (${l10n.generationValue(generation)})';
}

extension GenderLabel on Gender {
  String label(AppLocalizations l10n) => switch (this) {
    Gender.male => l10n.male,
    Gender.female => l10n.female,
    Gender.other => l10n.eventOther,
  };
}

extension MemberVisibilityLabel on MemberVisibility {
  String label(AppLocalizations l10n) => switch (this) {
    MemberVisibility.wholeClan => l10n.visibilityClan,
    MemberVisibility.relatives => l10n.visibilityRelatives,
  };
}
