import 'package:flutter/widgets.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/shared/widgets/app_choices.dart';
import 'package:gia_toc_so/shared/widgets/app_sheets.dart';

/// Nhắc trước bao nhiêu ngày: 1, 3, 7 hoặc tùy chỉnh.
class RemindDaysField extends StatelessWidget {
  const RemindDaysField({
    super.key,
    required this.days,
    required this.onChanged,
  });

  final int days;
  final ValueChanged<int> onChanged;

  static const _presets = [1, 3, 7];

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final custom = !_presets.contains(days);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.sm,
      children: [
        Text(l10n.remindLabel, style: context.textTheme.labelMedium),
        AppChoices<int?>(
          // Null là ô tùy chỉnh.
          values: const [..._presets, null],
          labelOf: (value) =>
              value == null && !custom ? l10n.custom : l10n.days(value ?? days),
          selected: custom ? null : days,
          layout: ChoiceLayout.equal,
          onSelected: (value) async {
            final picked =
                value ??
                await showOptions(
                  context,
                  title: l10n.remindLabel,
                  options: const [2, 5, 10, 14, 30],
                  labelOf: l10n.days,
                );
            if (picked != null) onChanged(picked);
          },
        ),
      ],
    );
  }
}
