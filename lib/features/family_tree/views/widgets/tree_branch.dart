import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_colors.dart';
import 'package:gia_toc_so/core/theme/app_radius.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/features/member/models/member.dart';
import 'package:gia_toc_so/features/member/viewmodels/members_view_model.dart';
import 'package:gia_toc_so/shared/widgets/app_pressable.dart';
import 'package:material_ui/material_ui.dart' show Icons;

import '../../viewmodels/family_tree_view_model.dart';
import 'tree_node_card.dart';

/// Một người và toàn bộ con cháu bên dưới, tự gọi lại chính nó cho từng con.
class TreeBranch extends ConsumerWidget {
  const TreeBranch({
    super.key,
    required this.member,
    required this.selectedKey,
    this.isRoot = false,
  });

  final Member member;

  /// Gắn vào ô đang chọn để biết vị trí của ô đó.
  final GlobalKey selectedKey;
  final bool isRoot;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tree = ref.watch(familyTreeViewModelProvider);
    final members = ref.watch(membersViewModelProvider);
    final spouse = isRoot ? members.byId(member.spouseId) : null;
    final children = [
      for (final child in members.childrenOf(member))
        if ((tree.branch == 0 || child.branch == tree.branch) &&
            (tree.lastGeneration == 0 ||
                child.generation <= tree.lastGeneration))
          child,
    ];
    final collapsed = !isRoot && tree.collapsed.contains(member.id);
    Widget node(Member person, {bool isSpouse = false}) {
      final selected = person.id == tree.selectedId;
      return TreeNodeCard(
        key: selected ? selectedKey : null,
        member: person,
        selected: selected,
        isSpouse: isSpouse,
      );
    }

    return Column(
      children: [
        if (spouse == null)
          node(member)
        else
          IntrinsicHeight(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                node(member),
                _SpouseLink(hasChildren: children.isNotEmpty),
                node(spouse, isSpouse: true),
              ],
            ),
          ),
        if (children.isNotEmpty) ...[
          const _VerticalLine(height: 12),
          if (!isRoot)
            _ToggleButton(
              collapsed: collapsed,
              count: children.length,
              onPressed: () =>
                  ref.read(familyTreeViewModelProvider.notifier).toggle(member),
            ),
          if (!collapsed) ...[
            const _VerticalLine(height: 12),
            Row(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (final (index, child) in children.indexed)
                  IntrinsicWidth(
                    child: Column(
                      children: [
                        // Vạch ngang nối anh chị em, hai đầu chỉ vẽ một nửa.
                        Row(
                          children: [
                            Expanded(
                              child: _HorizontalLine(visible: index > 0),
                            ),
                            Expanded(
                              child: _HorizontalLine(
                                visible: index < children.length - 1,
                              ),
                            ),
                          ],
                        ),
                        const _VerticalLine(height: 16),
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.xs,
                          ),
                          child: TreeBranch(
                            member: child,
                            selectedKey: selectedKey,
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ],
        ],
      ],
    );
  }
}

/// Trái tim nối vợ chồng, có con thì thêm vạch từ tim đi xuống.
class _SpouseLink extends StatelessWidget {
  const _SpouseLink({required this.hasChildren});

  final bool hasChildren;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: 44,
    child: Stack(
      alignment: Alignment.center,
      children: [
        const _HorizontalLine(),
        if (hasChildren)
          const Align(
            alignment: Alignment.bottomCenter,
            child: FractionallySizedBox(
              heightFactor: 0.5,
              child: _VerticalLine(),
            ),
          ),
        // Nền che đoạn vạch nằm sau trái tim.
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 2),
          color: context.theme.scaffoldBackgroundColor,
          child: Icon(Icons.favorite, size: 20, color: context.highlightColor),
        ),
      ],
    ),
  );
}

class _VerticalLine extends StatelessWidget {
  const _VerticalLine({this.height});

  final double? height;

  @override
  Widget build(BuildContext context) =>
      Container(width: 2, height: height, color: AppColors.accent);
}

class _HorizontalLine extends StatelessWidget {
  const _HorizontalLine({this.visible = true});

  final bool visible;

  @override
  Widget build(BuildContext context) =>
      Container(height: 2, color: visible ? AppColors.accent : null);
}

/// Mở rộng hoặc thu gọn con cháu của một người.
class _ToggleButton extends StatelessWidget {
  const _ToggleButton({
    required this.collapsed,
    required this.count,
    required this.onPressed,
  });

  final bool collapsed;
  final int count;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colorScheme;
    return Semantics(
      label: collapsed ? l10n.expandBranch(count) : l10n.collapseBranch,
      excludeSemantics: true,
      child: AppPressable(
        onPressed: onPressed,
        child: Container(
          constraints: const BoxConstraints(minWidth: 44, minHeight: 32),
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
          decoration: BoxDecoration(
            color: colors.surface,
            borderRadius: AppRadius.fullAll,
            border: Border.all(color: AppColors.accent),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (collapsed)
                Text('+$count', style: context.textTheme.labelMedium),
              Icon(
                collapsed ? Icons.expand_more : Icons.expand_less,
                size: 18,
                color: colors.onSurface,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
