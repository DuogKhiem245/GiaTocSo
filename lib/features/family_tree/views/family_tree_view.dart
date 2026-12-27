// Screen 12 – Cây gia phả.

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_radius.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/features/clan/viewmodels/clans_view_model.dart';
import 'package:gia_toc_so/features/main_navigation/viewmodels/main_tab_view_model.dart';
import 'package:gia_toc_so/features/member/models/member.dart';
import 'package:gia_toc_so/features/member/views/member_form_view.dart';
import 'package:gia_toc_so/shared/widgets/app_empty_state.dart';
import 'package:gia_toc_so/shared/widgets/app_small_button.dart';
import 'package:gia_toc_so/shared/widgets/app_tab_page.dart';
import 'package:material_ui/material_ui.dart' show Icons;

import '../viewmodels/family_tree_view_model.dart';
import 'full_screen_tree_view.dart';
import 'widgets/family_tree_canvas.dart';
import 'widgets/tree_filters.dart';
import 'widgets/tree_header.dart';

class FamilyTreeView extends ConsumerWidget {
  const FamilyTreeView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final (:clans, :activeId) = ref.watch(clansViewModelProvider);
    final clan = clans.where((clan) => clan.id == activeId).firstOrNull;
    final root = ref.watch(treeRootProvider);
    return SafeArea(
      bottom: false,
      child: Column(
        spacing: AppSpacing.md,
        children: [
          Padding(
            padding: AppSpacing.pagePadding.copyWith(top: AppSpacing.sm),
            child: TreeHeader(clan: clan),
          ),
          if (root == null)
            const Expanded(child: _EmptyTree())
          else ...[
            TreeFilters(root: root),
            Expanded(
              child: ClipRect(
                child: FamilyTreeCanvas(
                  root: root,
                  bottomInset:
                      MediaQuery.paddingOf(context).bottom +
                      AppTabPage.tabBarHeight,
                  onFullScreen: () => context.push(const FullScreenTreeView()),
                  footer: const _TreeFooter(),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// Gợi ý thao tác và nút thêm thành viên.
class _TreeFooter extends StatelessWidget {
  const _TreeFooter();

  @override
  Widget build(BuildContext context) => Column(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.start,
    spacing: AppSpacing.sm,
    children: [
      Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.xs,
        ),
        decoration: BoxDecoration(
          color: context.colorScheme.surface,
          borderRadius: AppRadius.lgAll,
          border: Border.all(color: context.colorScheme.outline),
        ),
        child: Text(
          context.l10n.treeGestureHint,
          style: context.textTheme.bodySmall,
        ),
      ),
      AppSmallButton(
        label: context.l10n.addMember,
        icon: Icons.person_add_alt_1_outlined,
        filled: true,
        onPressed: () => context.push(const MemberFormView()),
      ),
    ],
  );
}

class _EmptyTree extends StatelessWidget {
  const _EmptyTree();

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: AppSpacing.pagePadding.copyWith(bottom: AppTabPage.tabBarHeight),
      child: AppEmptyState(
        icon: Icons.account_tree_outlined,
        title: context.l10n.emptyTreeTitle,
        body: context.l10n.emptyTreeBody,
        action: context.l10n.addMember,
        onAction: () => context.push(const MemberFormView()),
      ),
    ),
  );
}

/// Đóng các trang đang mở và hiện [member] trên tab Gia phả.
void showOnFamilyTree(BuildContext context, WidgetRef ref, Member member) {
  ref.read(familyTreeViewModelProvider.notifier).focus(member);
  ref
      .read(mainTabViewModelProvider.notifier)
      .select(MainTabViewModel.familyTree);
  Navigator.of(context).popUntil((route) => route.isFirst);
}
