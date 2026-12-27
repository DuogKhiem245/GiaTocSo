// Nút lọc bo tròn có mũi tên, chạm vào để mở danh sách lựa chọn.

import 'package:flutter/widgets.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_radius.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:material_ui/material_ui.dart' show Icons;

import 'app_pressable.dart';
import 'app_sheets.dart';

class AppFilterPill extends StatelessWidget {
  const AppFilterPill({
    super.key,
    required this.label,
    required this.onPressed,
    this.active = false,
  });

  final String label;
  final VoidCallback onPressed;

  /// Đang lọc theo một giá trị cụ thể.
  final bool active;

  @override
  Widget build(BuildContext context) {
    final colors = context.colorScheme;
    final foreground = active ? colors.onPrimary : colors.onSurface;
    return AppPressable(
      onPressed: onPressed,
      child: Container(
        constraints: const BoxConstraints(minHeight: 36),
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.lg,
          AppSpacing.sm,
          AppSpacing.sm,
          AppSpacing.sm,
        ),
        decoration: BoxDecoration(
          color: active ? colors.primary : colors.surface,
          borderRadius: AppRadius.fullAll,
          border: Border.all(color: active ? colors.primary : colors.outline),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: AppSpacing.xs,
          children: [
            Text(
              label,
              style: context.textTheme.labelMedium!.copyWith(color: foreground),
            ),
            Icon(Icons.expand_more, size: 18, color: foreground),
          ],
        ),
      ),
    );
  }
}

/// Nút lọc chọn một giá trị trong danh sách, giá trị đầu là "tất cả".
class AppSelectPill<T extends Object> extends StatelessWidget {
  const AppSelectPill({
    super.key,
    required this.title,
    required this.value,
    required this.options,
    required this.labelOf,
    required this.onChanged,
  });

  final String title;
  final T value;
  final List<T> options;
  final String Function(T value) labelOf;
  final ValueChanged<T> onChanged;

  @override
  Widget build(BuildContext context) => AppFilterPill(
    label: labelOf(value),
    active: value != options.first,
    onPressed: () async {
      final picked = await showOptions(
        context,
        title: title,
        options: options,
        labelOf: labelOf,
      );
      if (picked != null) onChanged(picked);
    },
  );
}
