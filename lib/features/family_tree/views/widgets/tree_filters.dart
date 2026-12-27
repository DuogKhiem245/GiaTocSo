import 'dart:math';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/features/member/models/member.dart';
import 'package:gia_toc_so/features/member/viewmodels/members_view_model.dart';
import 'package:gia_toc_so/features/member/views/widgets/member_picker.dart';
import 'package:gia_toc_so/shared/widgets/app_filter_pill.dart';

import '../../viewmodels/family_tree_view_model.dart';

/// Bộ lọc của cây: số đời, chi họ, người làm gốc.
class TreeFilters extends ConsumerWidget {
  const TreeFilters({super.key, required this.root});

  final Member root;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final members = ref.watch(membersViewModelProvider);
    final tree = ref.watch(familyTreeViewModelProvider);
    final viewModel = ref.read(familyTreeViewModelProvider.notifier);
    final last = members.map((member) => member.generation).reduce(max);
    final branches = {for (final member in members) member.branch}.toList()
      ..sort();
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: AppSpacing.pagePadding,
      child: Row(
        spacing: AppSpacing.sm,
        children: [
          AppSelectPill(
            title: l10n.generation,
            value: tree.lastGeneration,
            options: [0, for (var i = last - 1; i > root.generation; i--) i],
            labelOf: (value) => l10n.generationRange(
              root.generation,
              value == 0 ? last : value,
            ),
            onChanged: viewModel.setLastGeneration,
          ),
          AppSelectPill(
            title: l10n.branch,
            value: tree.branch,
            options: [0, ...branches],
            labelOf: (value) =>
                value == 0 ? l10n.allBranches : l10n.branchValue(value),
            onChanged: viewModel.setBranch,
          ),
          AppFilterPill(
            label: l10n.treeRoot(root.name),
            active: tree.rootId != null,
            onPressed: () async {
              final picked = await showMemberPicker(
                context,
                title: l10n.chooseTreeRoot,
                members: rootCandidates(members),
              );
              if (picked?.member != null) viewModel.setRoot(picked!.member!);
            },
          ),
        ],
      ),
    );
  }
}
