import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/core/utils/date_utils.dart';
import 'package:gia_toc_so/core/utils/lunar_calendar.dart';
import 'package:gia_toc_so/shared/widgets/app_text_field.dart';

/// Ngày sinh dương lịch, hoặc chỉ có năm. Cả hai null là để trống.
typedef BirthInput = ({DateTime? date, int? year});

/// Đọc ô ngày sinh "20/3/1955" hoặc "1955", trả về null nếu sai.
BirthInput? parseBirth(
  String input, {
  required bool lunar,
  required bool yearOnly,
}) {
  final text = input.trim();
  if (text.isEmpty) return (date: null, year: null);
  final now = DateTime.now();
  final year = int.tryParse(text);
  if (year != null) {
    return year > 0 && year <= now.year ? (date: null, year: year) : null;
  }
  final match = RegExp(r'^(\d{1,2})[/.-](\d{1,2})[/.-](\d{4})$')
      .firstMatch(text);
  if (yearOnly || match == null) return null;
  final [d, m, y] = [for (var i = 1; i <= 3; i++) int.parse(match[i]!)];
  final date = lunar ? LunarDate.toSolar(d, m, y) : DateTime(y, m, d);
  // DateTime(2020, 2, 31) tự nhảy sang tháng 3 nên phải so lại.
  if (date == null ||
      (!lunar && (date.day != d || date.month != m)) ||
      date.isAfter(now)) {
    return null;
  }
  return (date: date, year: null);
}

/// Ô ngày sinh: nhập theo âm hoặc dương lịch, hoặc chỉ nhập năm.
class BirthDateField extends StatelessWidget {
  const BirthDateField({
    super.key,
    required this.controller,
    required this.lunar,
    required this.yearOnly,
    required this.onLunar,
    required this.onYearOnly,
  });

  final TextEditingController controller;
  final bool lunar;
  final bool yearOnly;
  final ValueChanged<bool> onLunar;
  final ValueChanged<bool> onYearOnly;

  /// Ngày tương ứng ở lịch còn lại, để người dùng kiểm tra.
  String? _otherCalendar(BuildContext context) {
    final date = parseBirth(
      controller.text,
      lunar: lunar,
      yearOnly: yearOnly,
    )?.date;
    if (date == null) return null;
    return lunar
        ? context.l10n.sameSolarDate(date.dmy)
        : context.l10n.sameLunarDate(LunarDate.from(date).text);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final text = context.textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.sm,
      children: [
        if (!yearOnly)
          CupertinoSlidingSegmentedControl<bool>(
            groupValue: lunar,
            thumbColor: context.colorScheme.primaryContainer,
            onValueChanged: (value) => onLunar(value!),
            children: {
              false: Text(l10n.solarCalendar, style: text.labelMedium),
              true: Text(l10n.lunarCalendar, style: text.labelMedium),
            },
          ),
        AppTextField(
          label: yearOnly ? l10n.birthYear : l10n.birthDate,
          placeholder: yearOnly ? l10n.birthYearHint : l10n.birthDateHint,
          controller: controller,
          keyboardType: yearOnly
              ? TextInputType.number
              : TextInputType.datetime,
          validator: (value) =>
              parseBirth(value, lunar: lunar, yearOnly: yearOnly) != null
              ? null
              : yearOnly
              ? l10n.errorYear
              : l10n.errorDate,
        ),
        ListenableBuilder(
          listenable: controller,
          builder: (context, _) {
            final other = _otherCalendar(context);
            return other == null
                ? const SizedBox.shrink()
                : Text(other, style: text.bodySmall);
          },
        ),
        MergeSemantics(
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => onYearOnly(!yearOnly),
            child: Row(
              spacing: AppSpacing.xs,
              children: [
                CupertinoCheckbox(
                  value: yearOnly,
                  activeColor: context.colorScheme.primary,
                  checkColor: context.colorScheme.onPrimary,
                  // Cả dòng đều chạm được nên ô tích không cần vùng chạm rộng.
                  tapTargetSize: const Size(24, 44),
                  onChanged: (value) => onYearOnly(value!),
                ),
                Expanded(
                  child: Text(l10n.birthYearOnly, style: text.bodySmall),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
