import 'package:flutter/widgets.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/utils/date_utils.dart';
import 'package:gia_toc_so/core/utils/lunar_calendar.dart';
import 'package:gia_toc_so/shared/widgets/app_info_rows.dart';
import 'package:gia_toc_so/shared/widgets/app_note.dart';
import 'package:gia_toc_so/shared/widgets/app_section_card.dart';
import 'package:material_ui/material_ui.dart' show Icons;

import '../../models/member.dart';

/// Ngày sinh, quê quán, nơi ở, nghề nghiệp.
class MemberInfoCard extends StatelessWidget {
  const MemberInfoCard({super.key, required this.member});

  final Member member;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final birthDate = member.birthDate;
    return AppSectionCard(
      title: l10n.personalInfo,
      children: [
        AppInfoRows(
          rows: [
            if (birthDate != null)
              (
                l10n.birthDate,
                '${birthDate.dmy} '
                    '(${l10n.lunarShort(LunarDate.from(birthDate).text)})',
              )
            else
              (l10n.birthYear, '${member.birthYear ?? '?'}'),
            if (member.deceased) (l10n.deathYear, '${member.deathYear ?? '?'}'),
            (l10n.homePlace, member.homePlace),
            (l10n.residence, member.residence),
            (l10n.occupation, member.occupation),
          ],
        ),
        AppNote(icon: Icons.lock_outline, text: l10n.contactPrivate),
      ],
    );
  }
}
