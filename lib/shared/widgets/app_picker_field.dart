// Ô chọn: trông như ô nhập, chạm vào để mở danh sách hoặc bảng chọn ngày.

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_radius.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:material_ui/material_ui.dart' show Icons;

import 'app_sheets.dart';

class AppPickerField extends StatelessWidget {
  const AppPickerField({
    super.key,
    required this.label,
    required this.value,
    required this.onPressed,
    this.icon = Icons.expand_more,
  });

  final String label;
  final String value;
  final VoidCallback onPressed;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final colors = context.colorScheme;
    final text = context.textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.xs,
      children: [
        Text(label, style: text.labelMedium),
        CupertinoButton(
          padding: EdgeInsets.zero,
          onPressed: onPressed,
          child: Container(
            padding: const EdgeInsets.all(AppSpacing.md),
            decoration: BoxDecoration(
              color: context.theme.scaffoldBackgroundColor,
              borderRadius: AppRadius.mdAll,
              border: Border.all(color: colors.outline),
            ),
            child: Row(
              spacing: AppSpacing.sm,
              children: [
                Expanded(child: Text(value, style: text.bodyMedium)),
                Icon(icon, size: 20, color: colors.onSurfaceVariant),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

/// Ô chọn một giá trị trong danh sách có sẵn.
class AppSelectField<T extends Object> extends StatelessWidget {
  const AppSelectField({
    super.key,
    required this.label,
    required this.value,
    required this.options,
    required this.labelOf,
    required this.onChanged,
  });

  final String label;
  final T value;
  final List<T> options;
  final String Function(T value) labelOf;
  final ValueChanged<T> onChanged;

  @override
  Widget build(BuildContext context) => AppPickerField(
    label: label,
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
