// Nhóm các dòng trong một thẻ, có vạch ngăn: menu Cá nhân, Cài đặt...

import 'package:adaptive_platform_ui/adaptive_platform_ui.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:material_ui/material_ui.dart' show Icons;

import 'app_card.dart';
import 'app_sheets.dart';

class AppListGroup extends StatelessWidget {
  const AppListGroup({super.key, this.title, required this.children});

  final String? title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    spacing: AppSpacing.sm,
    children: [
      if (title != null) Text(title!, style: context.textTheme.titleMedium),
      AppCard(
        padding: 0,
        child: Column(
          children: [
            for (final (index, child) in children.indexed) ...[
              if (index > 0)
                Container(height: 1, color: context.colorScheme.outline),
              child,
            ],
          ],
        ),
      ),
    ],
  );
}

/// Một dòng: icon, tên, mô tả, giá trị hoặc nút ở bên phải.
class AppListTile extends StatelessWidget {
  const AppListTile({
    super.key,
    required this.icon,
    required this.label,
    this.subtitle,
    this.value,
    this.trailing,
    this.onPressed,
  });

  final IconData icon;
  final String label;
  final String? subtitle;

  /// Chữ nằm bên phải, ví dụ "Tiếng Việt".
  final String? value;

  /// Thay cho mũi tên ở cuối dòng.
  final Widget? trailing;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final colors = context.colorScheme;
    final text = context.textTheme;
    final row = Container(
      constraints: const BoxConstraints(minHeight: 52),
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.sm,
      ),
      child: Row(
        spacing: AppSpacing.md,
        children: [
          Icon(icon, size: 20, color: context.highlightColor),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: text.bodyMedium),
                if (subtitle != null) Text(subtitle!, style: text.bodySmall),
              ],
            ),
          ),
          if (value != null)
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 150),
              child: Text(
                value!,
                textAlign: TextAlign.end,
                style: text.labelMedium!.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
            ),
          if (trailing != null)
            trailing!
          else if (onPressed != null)
            Icon(Icons.chevron_right, size: 20, color: colors.onSurfaceVariant),
        ],
      ),
    );
    if (onPressed == null) return row;
    return CupertinoButton(
      padding: EdgeInsets.zero,
      onPressed: onPressed,
      child: row,
    );
  }
}

/// Một dòng có công tắc bật/tắt.
class AppSwitchTile extends StatelessWidget {
  const AppSwitchTile({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
    required this.onChanged,
    this.subtitle,
  });

  final IconData icon;
  final String label;
  final String? subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) => MergeSemantics(
    child: AppListTile(
      icon: icon,
      label: label,
      subtitle: subtitle,
      trailing: AdaptiveSwitch(
        value: value,
        activeColor: context.colorScheme.primary,
        onChanged: onChanged,
      ),
    ),
  );
}

/// Một dòng chọn giá trị trong danh sách có sẵn.
class AppSelectTile<T extends Object> extends StatelessWidget {
  const AppSelectTile({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
    required this.options,
    required this.labelOf,
    required this.onChanged,
    this.subtitle,
  });

  final IconData icon;
  final String label;
  final String? subtitle;
  final T value;
  final List<T> options;
  final String Function(T value) labelOf;
  final ValueChanged<T> onChanged;

  @override
  Widget build(BuildContext context) => AppListTile(
    icon: icon,
    label: label,
    subtitle: subtitle,
    value: labelOf(value),
    onPressed: () async {
      final picked = await showOptions(
        context,
        title: label,
        options: options,
        labelOf: labelOf,
      );
      if (picked != null) onChanged(picked);
    },
  );
}
