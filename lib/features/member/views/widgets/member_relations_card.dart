import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_colors.dart';
import 'package:gia_toc_so/core/theme/app_radius.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/shared/widgets/app_pressable.dart';
import 'package:gia_toc_so/shared/widgets/app_info_rows.dart';
import 'package:gia_toc_so/shared/widgets/app_section_card.dart';

import '../../models/member.dart';
import '../../viewmodels/members_view_model.dart';
import '../member_detail_view.dart';

/// Sơ đồ rút gọn cha mẹ → thành viên → con cái, và danh sách người thân.
class MemberRelationsCard extends ConsumerWidget {
  const MemberRelationsCard({super.key, required this.member});

  final Member member;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final members = ref.watch(membersViewModelProvider);
    final father = members.byId(member.fatherId);
    final mother = members.byId(member.motherId);
    final spouse = members.byId(member.spouseId);
    final siblings = members.siblingsOf(member);
    final children = members.childrenOf(member);
    final parents = [?father, ?mother];
    final hasFamily =
        parents.isNotEmpty ||
        spouse != null ||
        siblings.isNotEmpty ||
        children.isNotEmpty;
    String names(List<Member> people) =>
        people.map((person) => person.name).join(', ');

    return AppSectionCard(
      title: l10n.familyRelations,
      children: [
        if (!hasFamily)
          Text(l10n.noRelations, style: context.textTheme.bodySmall)
        else ...[
          if (parents.isNotEmpty || children.isNotEmpty)
            Container(
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                color: context.theme.scaffoldBackgroundColor,
                borderRadius: AppRadius.mdAll,
                border: Border.all(color: context.colorScheme.outline),
              ),
              child: Column(
                children: [
                  if (parents.isNotEmpty) ...[
                    _PeopleRow(people: parents),
                    const _Line(),
                  ],
                  _PersonChip(member: member, current: true),
                  if (children.isNotEmpty) ...[
                    const _Line(),
                    _PeopleRow(people: children),
                  ],
                ],
              ),
            ),
          AppInfoRows(
            rows: [
              (l10n.father, father?.name ?? ''),
              (l10n.mother, mother?.name ?? ''),
              (
                spouse?.gender == Gender.male ? l10n.husband : l10n.wife,
                spouse?.name ?? '',
              ),
              (l10n.siblings, names(siblings)),
              (l10n.children, names(children)),
            ],
          ),
        ],
      ],
    );
  }
}

class _Line extends StatelessWidget {
  const _Line();

  @override
  Widget build(BuildContext context) =>
      Container(width: 2, height: 14, color: AppColors.accent);
}

class _PeopleRow extends StatelessWidget {
  const _PeopleRow({required this.people});

  final List<Member> people;

  @override
  Widget build(BuildContext context) => Wrap(
    alignment: WrapAlignment.center,
    spacing: AppSpacing.sm,
    runSpacing: AppSpacing.sm,
    children: [for (final person in people) _PersonChip(member: person)],
  );
}

/// Tên một người, chạm vào để mở hồ sơ người đó.
class _PersonChip extends StatelessWidget {
  const _PersonChip({required this.member, this.current = false});

  final Member member;

  /// Chính là người đang xem.
  final bool current;

  @override
  Widget build(BuildContext context) {
    final colors = context.colorScheme;
    final chip = Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: current ? colors.primary : colors.surface,
        borderRadius: AppRadius.smAll,
        border: Border.all(color: current ? colors.primary : colors.outline),
      ),
      child: Text(
        member.name,
        style: context.textTheme.labelMedium!.copyWith(
          color: current ? colors.onPrimary : colors.onSurface,
        ),
      ),
    );
    if (current) return chip;
    return AppPressable(
      onPressed: () => context.push(MemberDetailView(memberId: member.id)),
      child: chip,
    );
  }
}
