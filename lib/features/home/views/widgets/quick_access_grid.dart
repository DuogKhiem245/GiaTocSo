import 'package:flutter/widgets.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_radius.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/shared/widgets/app_dialogs.dart';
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
    void later() => showComingSoon(context);
    return Column(
      spacing: AppSpacing.sm,
      children: [
        _row([
          _Shortcut(Icons.account_tree_outlined, l10n.shortcutTree, onOpenTree),
          _Shortcut(Icons.group_outlined, l10n.roleMember, later),
          _Shortcut(Icons.diversity_3, l10n.shortcutKinship, later),
          _Shortcut(Icons.history_edu, l10n.shortcutHistory, later),
        ]),
        _row([
          _Shortcut(Icons.account_balance, l10n.shortcutTemple, later),
          _Shortcut(Icons.landscape_outlined, l10n.shortcutGraves, later),
          _Shortcut(Icons.spa_outlined, l10n.shortcutMemorial, later),
          _Shortcut(Icons.ios_share, l10n.exportTree, later),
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
