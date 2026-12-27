import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/core/utils/lunar_calendar.dart';
import 'package:gia_toc_so/shared/widgets/app_small_button.dart';
import 'package:material_ui/material_ui.dart' show Icons;

/// Tháng đang xem, nút lùi/tới một tháng và nút về hôm nay.
class MonthBar extends StatelessWidget {
  const MonthBar({
    super.key,
    required this.month,
    required this.showLunar,
    required this.onChange,
    required this.onToday,
  });

  final DateTime month;
  final bool showLunar;

  /// -1 là tháng trước, 1 là tháng sau.
  final ValueChanged<int> onChange;
  final VoidCallback onToday;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final text = context.textTheme;
    // Lấy ngày 15 làm tháng âm chính của tháng dương này.
    final lunar = LunarDate.from(DateTime(month.year, month.month, 15));
    return Row(
      children: [
        _Arrow(
          icon: Icons.chevron_left,
          label: l10n.previousMonth,
          onPressed: () => onChange(-1),
        ),
        Expanded(
          child: Column(
            children: [
              Text(
                l10n.monthYear(month.month, '${month.year}'),
                textAlign: TextAlign.center,
                style: text.titleMedium,
              ),
              if (showLunar)
                Text(l10n.lunarMonth(lunar.month), style: text.bodySmall),
            ],
          ),
        ),
        _Arrow(
          icon: Icons.chevron_right,
          label: l10n.nextMonth,
          onPressed: () => onChange(1),
        ),
        AppGap.hSm,
        AppSmallButton(label: l10n.today, onPressed: onToday),
      ],
    );
  }
}

class _Arrow extends StatelessWidget {
  const _Arrow({
    required this.icon,
    required this.label,
    required this.onPressed,
  });

  final IconData icon;
  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => CupertinoButton(
    padding: EdgeInsets.zero,
    onPressed: onPressed,
    child: Icon(
      icon,
      color: context.colorScheme.onSurface,
      semanticLabel: label,
    ),
  );
}
