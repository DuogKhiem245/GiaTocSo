// Screen 13 – Danh sách thành viên.

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/features/clan/viewmodels/clans_view_model.dart';
import 'package:gia_toc_so/shared/widgets/app_back_header.dart';
import 'package:gia_toc_so/shared/widgets/app_filter_pill.dart';
import 'package:gia_toc_so/shared/widgets/app_icon_button.dart';
import 'package:gia_toc_so/shared/widgets/app_page.dart';
import 'package:gia_toc_so/shared/widgets/app_search_field.dart';
import 'package:material_ui/material_ui.dart' show Icons;

import '../models/member.dart';
import '../viewmodels/members_view_model.dart';
import 'member_detail_view.dart';
import 'member_form_view.dart';
import 'widgets/member_row.dart';

enum _Status { all, living, deceased }

enum _GroupBy { generation, branch }

class MembersView extends ConsumerStatefulWidget {
  const MembersView({super.key});

  @override
  ConsumerState<MembersView> createState() => _MembersViewState();
}

class _MembersViewState extends ConsumerState<MembersView> {
  String _query = '';
  int _generation = 0; // 0 là tất cả
  int _branch = 0;
  _Status _status = _Status.all;
  _GroupBy _groupBy = _GroupBy.generation;

  bool _matches(Member member) =>
      member.name.toLowerCase().contains(_query) &&
      (_generation == 0 || member.generation == _generation) &&
      (_branch == 0 || member.branch == _branch) &&
      (_status == _Status.all ||
          member.deceased == (_status == _Status.deceased));

  int _groupOf(Member member) =>
      _groupBy == _GroupBy.generation ? member.generation : member.branch;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final text = context.textTheme;
    final members = ref.watch(membersViewModelProvider);
    final (:clans, :activeId) = ref.watch(clansViewModelProvider);
    final clan = clans.where((clan) => clan.id == activeId).firstOrNull;
    final generations = _sorted(members.map((member) => member.generation));
    final branches = _sorted(members.map((member) => member.branch));
    final found = members.where(_matches).toList();
    return AppPage(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.md,
        children: [
          AppBackHeader(
            title: l10n.clanMembers,
            subtitle: clan == null
                ? null
                : '${l10n.memberCount(clan.memberCount)} · ${clan.name}',
            actions: [
              AppIconButton(
                icon: Icons.person_add_alt_1_outlined,
                label: l10n.addMember,
                filled: true,
                onPressed: () => context.push(const MemberFormView()),
              ),
            ],
          ),
          AppSearchField(
            placeholder: l10n.memberSearchHint,
            onChanged: (value) =>
                setState(() => _query = value.trim().toLowerCase()),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            clipBehavior: Clip.none,
            child: Row(
              spacing: AppSpacing.sm,
              children: [
                AppSelectPill(
                  title: l10n.generation,
                  value: _generation,
                  options: [0, ...generations],
                  labelOf: (value) => value == 0
                      ? l10n.allGenerations
                      : l10n.generationOrdinal(value),
                  onChanged: (value) => setState(() => _generation = value),
                ),
                AppSelectPill(
                  title: l10n.branch,
                  value: _branch,
                  options: [0, ...branches],
                  labelOf: (value) =>
                      value == 0 ? l10n.allBranches : l10n.branchValue(value),
                  onChanged: (value) => setState(() => _branch = value),
                ),
                AppSelectPill(
                  title: l10n.memberStatus,
                  value: _status,
                  options: _Status.values,
                  labelOf: (value) => switch (value) {
                    _Status.all => l10n.memberStatus,
                    _Status.living => l10n.living,
                    _Status.deceased => l10n.deceased,
                  },
                  onChanged: (value) => setState(() => _status = value),
                ),
                AppSelectPill(
                  title: l10n.groupBy,
                  value: _groupBy,
                  options: _GroupBy.values,
                  labelOf: (value) => switch (value) {
                    _GroupBy.generation => l10n.byGeneration,
                    _GroupBy.branch => l10n.byBranch,
                  },
                  onChanged: (value) => setState(() => _groupBy = value),
                ),
              ],
            ),
          ),
          if (found.isEmpty)
            Padding(
              padding: const EdgeInsets.all(AppSpacing.xxl),
              child: Text(
                l10n.memberNotFound,
                textAlign: TextAlign.center,
                style: text.bodySmall,
              ),
            ),
          for (final group in _sorted(found.map(_groupOf)))
            _Group(
              title: _groupBy == _GroupBy.generation
                  ? l10n.generationOrdinal(group)
                  : l10n.branchValue(group),
              members: [
                for (final member in found)
                  if (_groupOf(member) == group) member,
              ],
            ),
          AppGap.vSm,
        ],
      ),
    );
  }

  /// Bỏ số trùng và xếp tăng dần.
  static List<int> _sorted(Iterable<int> values) =>
      values.toSet().toList()..sort();
}

/// Các thành viên cùng đời hoặc cùng chi.
class _Group extends StatelessWidget {
  const _Group({required this.title, required this.members});

  final String title;
  final List<Member> members;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: AppSpacing.sm),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.sm,
      children: [
        Row(
          children: [
            Expanded(child: Text(title, style: context.textTheme.titleMedium)),
            Text(
              context.l10n.memberCount(members.length),
              style: context.textTheme.bodySmall,
            ),
          ],
        ),
        for (final member in members)
          MemberRow(
            member: member,
            onPressed: () =>
                context.push(MemberDetailView(memberId: member.id)),
          ),
      ],
    ),
  );
}
