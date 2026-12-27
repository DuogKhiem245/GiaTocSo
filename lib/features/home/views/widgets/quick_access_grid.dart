import 'package:flutter/widgets.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_radius.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/features/family_tree/views/export_tree_view.dart';
import 'package:gia_toc_so/features/heritage/views/ancestral_hall_view.dart';
import 'package:gia_toc_so/features/heritage/views/graves_view.dart';
import 'package:gia_toc_so/features/heritage/views/history_view.dart';
import 'package:gia_toc_so/features/heritage/views/memorial_view.dart';
import 'package:gia_toc_so/features/member/views/kinship_view.dart';
import 'package:gia_toc_so/features/member/views/members_view.dart';
import 'package:gia_toc_so/shared/widgets/app_icon_box.dart';
import 'package:gia_toc_so/shared/widgets/app_pressable.dart';
import 'package:material_ui/material_ui.dart' show Icons;

/// Tám lối tắt, bốn ô mỗi hàng.
class QuickAccessGrid extends StatelessWidget {
  const QuickAccessGrid({super.key, required this.onOpenTree});

  final VoidCallback onOpenTree;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    VoidCallback open(Widget page) =>
        () => context.push(page);
    return Column(
      spacing: AppSpacing.sm,
      children: [
        _row([
          _Shortcut(Icons.account_tree_outlined, l10n.shortcutTree, onOpenTree),
          _Shortcut(
            Icons.group_outlined,
            l10n.roleMember,
            open(const MembersView()),
          ),
          _Shortcut(
            Icons.diversity_3,
            l10n.shortcutKinship,
            open(const KinshipView()),
          ),
          _Shortcut(
            Icons.history_edu,
            l10n.shortcutHistory,
            open(const HistoryView()),
          ),
        ]),
        _row([
          _Shortcut(
            Icons.account_balance,
            l10n.shortcutTemple,
            open(const AncestralHallView()),
          ),
          _Shortcut(
            Icons.landscape_outlined,
            l10n.shortcutGraves,
            open(const GravesView()),
          ),
          _Shortcut(
            Icons.spa_outlined,
            l10n.shortcutMemorial,
            open(const MemorialView()),
          ),
          _Shortcut(
            Icons.ios_share,
            l10n.exportTree,
            open(const ExportTreeView()),
          ),
        ]),
      ],
    );
  }

  Widget _row(List<Widget> children) => IntrinsicHeight(
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.sm,
      children: [for (final child in children) Expanded(child: child)],
    ),
  );
}

class _Shortcut extends StatelessWidget {
  const _Shortcut(this.icon, this.label, this.onPressed);

  final IconData icon;
  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => AppPressable(
    onPressed: onPressed,
    child: Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.xs,
        vertical: AppSpacing.md,
      ),
      decoration: BoxDecoration(
        color: context.colorScheme.surface,
        borderRadius: AppRadius.lgAll,
        border: Border.all(color: context.colorScheme.outline),
      ),
      child: Column(
        spacing: AppSpacing.sm,
        children: [
          AppIconBox(icon: icon, size: 40),
          Text(
            label,
            textAlign: TextAlign.center,
            style: context.textTheme.bodySmall!.copyWith(
              color: context.colorScheme.onSurface,
            ),
          ),
        ],
      ),
    ),
  );
}
