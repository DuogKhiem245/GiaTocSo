import 'dart:math';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/features/clan/viewmodels/clans_view_model.dart';
import 'package:gia_toc_so/shared/widgets/app_dialogs.dart';
import 'package:gia_toc_so/shared/widgets/app_picker_field.dart';
import 'package:gia_toc_so/shared/widgets/app_section_card.dart';
import 'package:gia_toc_so/shared/widgets/app_text_button.dart';

import '../../models/member.dart';
import '../../viewmodels/members_view_model.dart';
import 'member_picker.dart';

/// Vị trí của một thành viên trong gia phả.
typedef MemberLineage = ({
  String? fatherId,
  String? motherId,
  String? spouseId,
  int branch,
  int generation,
});

/// Chi, đời, cha, mẹ và vợ/chồng. Chọn cha hoặc mẹ thì đời, chi tự đổi theo.
class MemberLineageCard extends ConsumerWidget {
  const MemberLineageCard({
    super.key,
    required this.member,
    required this.lineage,
    required this.onChanged,
  });

  /// Người đang sửa, null là thêm mới.
  final Member? member;
  final MemberLineage lineage;
  final ValueChanged<MemberLineage> onChanged;

  void _update({
    required String? fatherId,
    required String? motherId,
    Member? parent,
  }) => onChanged((
    fatherId: fatherId,
    motherId: motherId,
    spouseId: lineage.spouseId,
    branch: parent?.branch ?? lineage.branch,
    generation: parent == null ? lineage.generation : parent.generation + 1,
  ));

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final members = ref.watch(membersViewModelProvider);
    final clans = ref.watch(clansViewModelProvider);
    final clan = clans.clans
        .where((clan) => clan.id == clans.activeId)
        .firstOrNull;
    // Không cho chọn chính mình hoặc con cháu làm cha mẹ.
    final excluded = {
      member?.id,
      if (member != null)
        for (final person in members.descendantsOf(member!)) person.id,
    };
    final others = [
      for (final person in members)
        if (!excluded.contains(person.id)) person,
    ];
    final maxBranch = [
      clan?.branches ?? 1,
      lineage.branch,
      for (final person in members) person.branch,
    ].reduce(max);
    final maxGeneration = [
      lineage.generation,
      for (final person in members) person.generation + 1,
    ].reduce(max);
    return AppSectionCard(
      title: l10n.branchAndRelations,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: AppSpacing.md,
          children: [
            Expanded(
              child: AppSelectField(
                label: l10n.branch,
                value: lineage.branch,
                options: [for (var i = 1; i <= maxBranch; i++) i],
                labelOf: l10n.branchValue,
                onChanged: (value) => onChanged((
                  fatherId: lineage.fatherId,
                  motherId: lineage.motherId,
                  spouseId: lineage.spouseId,
                  branch: value,
                  generation: lineage.generation,
                )),
              ),
            ),
            Expanded(
              child: AppSelectField(
                label: l10n.generationSuggested,
                value: lineage.generation,
                options: [for (var i = 1; i <= maxGeneration; i++) i],
                labelOf: l10n.generationOrdinal,
                onChanged: (value) => onChanged((
                  fatherId: lineage.fatherId,
                  motherId: lineage.motherId,
                  spouseId: lineage.spouseId,
                  branch: lineage.branch,
                  generation: value,
                )),
              ),
            ),
          ],
        ),
        MemberPickerField(
          label: l10n.father,
          value: members.byId(lineage.fatherId),
          members: [
            for (final person in others)
              if (person.gender != Gender.female) person,
          ],
          onChanged: (father) => _update(
            fatherId: father?.id,
            motherId: lineage.motherId ?? father?.spouseId,
            parent: father,
          ),
        ),
        MemberPickerField(
          label: l10n.mother,
          value: members.byId(lineage.motherId),
          members: [
            for (final person in others)
              if (person.gender != Gender.male) person,
          ],
          onChanged: (mother) => _update(
            fatherId: lineage.fatherId ?? mother?.spouseId,
            motherId: mother?.id,
            parent: mother,
          ),
        ),
        MemberPickerField(
          label: l10n.spouse,
          value: members.byId(lineage.spouseId),
          members: others,
          onChanged: (spouse) => onChanged((
            fatherId: lineage.fatherId,
            motherId: lineage.motherId,
            spouseId: spouse?.id,
            branch: lineage.branch,
            generation: lineage.generation,
          )),
        ),
        Align(
          alignment: Alignment.centerLeft,
          child: AppTextButton(
            label: '+ ${l10n.addOtherRelation}',
            color: context.highlightColor,
            onPressed: () => showComingSoon(context),
          ),
        ),
      ],
    );
  }
}
