// Dãy lựa chọn, chọn một: bộ lọc cuộn ngang, xuống hàng, hoặc chia đều.

import 'package:flutter/widgets.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_radius.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';

import 'app_pressable.dart';

enum ChoiceLayout {
  /// Một hàng cuộn ngang.
  scroll,

  /// Tự xuống hàng khi hết chỗ.
  wrap,

  /// Một hàng chia đều.
  equal,
}

class AppChoices<T> extends StatelessWidget {
  const AppChoices({
    super.key,
    required this.values,
    required this.labelOf,
    required this.selected,
    required this.onSelected,
    this.layout = ChoiceLayout.scroll,
    this.iconOf,
  });

  final List<T> values;
  final String Function(T value) labelOf;
  final T? selected;
  final ValueChanged<T> onSelected;
  final ChoiceLayout layout;

  /// Icon nằm trên nhãn.
  final IconData Function(T value)? iconOf;

  @override
  Widget build(BuildContext context) {
    final items = [
      for (final value in values)
        _Choice(
          label: labelOf(value),
          icon: iconOf?.call(value),
          pill: layout != ChoiceLayout.equal,
          selected: value == selected,
          onPressed: () => onSelected(value),
        ),
    ];
    return switch (layout) {
      ChoiceLayout.scroll => SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        clipBehavior: Clip.none,
        child: Row(spacing: AppSpacing.sm, children: items),
      ),
      ChoiceLayout.wrap => Wrap(
        spacing: AppSpacing.sm,
        runSpacing: AppSpacing.sm,
        children: items,
      ),
      ChoiceLayout.equal => IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpacing.sm,
          children: [for (final item in items) Expanded(child: item)],
        ),
      ),
    };
  }
}

class _Choice extends StatelessWidget {
  const _Choice({
    required this.label,
    required this.icon,
    required this.pill,
    required this.selected,
    required this.onPressed,
  });

  final String label;
  final IconData? icon;
  final bool pill;
  final bool selected;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final colors = context.colorScheme;
    final foreground = selected ? colors.onPrimary : colors.onSurface;
    return Semantics(
      selected: selected,
      child: AppPressable(
        onPressed: onPressed,
        child: Container(
          constraints: BoxConstraints(minHeight: pill ? 36 : 44),
          padding: EdgeInsets.symmetric(
            horizontal: pill ? AppSpacing.lg : AppSpacing.xs,
            vertical: AppSpacing.sm,
          ),
          decoration: BoxDecoration(
            color: selected ? colors.primary : colors.surface,
            borderRadius: pill ? AppRadius.fullAll : AppRadius.mdAll,
            border: Border.all(
              color: selected ? colors.primary : colors.outline,
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: AppSpacing.xs,
            children: [
              if (icon != null) Icon(icon, size: 20, color: foreground),
              Text(
                label,
                textAlign: TextAlign.center,
                style: context.textTheme.labelMedium!.copyWith(
                  color: foreground,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
