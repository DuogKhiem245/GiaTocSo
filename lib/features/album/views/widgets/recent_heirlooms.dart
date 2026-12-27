import 'package:flutter/widgets.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_radius.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/shared/widgets/app_card.dart';
import 'package:gia_toc_so/shared/widgets/app_pressable.dart';
import 'package:gia_toc_so/shared/widgets/app_sheets.dart';
import 'package:gia_toc_so/shared/widgets/avatar_widget.dart';
import 'package:gia_toc_so/shared/widgets/app_small_button.dart';
import 'package:gia_toc_so/core/utils/date_utils.dart';
import 'package:material_ui/material_ui.dart' show Icons;

import '../../models/heirloom.dart';
import 'heirloom_labels.dart';

/// Danh sách kỷ vật, lọc theo thế hệ, thành viên và năm.
class RecentHeirlooms extends StatefulWidget {
  const RecentHeirlooms({super.key, required this.heirlooms});

  final List<Heirloom> heirlooms;

  @override
  State<RecentHeirlooms> createState() => _RecentHeirloomsState();
}

class _RecentHeirloomsState extends State<RecentHeirlooms> {
  // Null là tất cả.
  int? _generation;
  String? _author;
  int? _year;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final all = widget.heirlooms;
    final shown = [
      for (final heirloom in all)
        if ((_generation == null || heirloom.generation == _generation) &&
            (_author == null || heirloom.author == _author) &&
            (_year == null || heirloom.date.year == _year))
          heirloom,
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.sm,
      children: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          clipBehavior: Clip.none,
          child: Row(
            spacing: AppSpacing.sm,
            children: [
              _filter<int>(
                l10n.generation,
                _generation,
                {for (final item in all) item.generation}.toList()..sort(),
                l10n.generationValue,
                (value) => _generation = value,
              ),
              _filter<String>(
                l10n.roleMember,
                _author,
                {for (final item in all) item.author}.toList(),
                (value) => value,
                (value) => _author = value,
              ),
              _filter<int>(
                l10n.time,
                _year,
                {for (final item in all) item.date.year}.toList()..sort(),
                (value) => '$value',
                (value) => _year = value,
              ),
            ],
          ),
        ),
        if (shown.isEmpty)
          AppCard(
            child: Text(
              l10n.noHeirlooms,
              textAlign: TextAlign.center,
              style: context.textTheme.bodySmall,
            ),
          ),
        for (final heirloom in shown)
          _HeirloomRow(
            heirloom: heirloom,
            onPressed: () => openHeirloom(context, heirloom, shown),
          ),
      ],
    );
  }

  /// Nút lọc: chạm để chọn một giá trị, đang lọc thì chạm để chọn lại.
  Widget _filter<T extends Object>(
    String label,
    T? value,
    List<T> options,
    String Function(T value) labelOf,
    ValueChanged<T?> onChanged,
  ) => AppSmallButton(
    label: '$label: ${value == null ? context.l10n.all : labelOf(value)}',
    icon: Icons.filter_list,
    onPressed: () async {
      // Bọc trong record để phân biệt "Tất cả" với huỷ.
      final picked = await showOptions<(T?,)>(
        context,
        title: label,
        options: [(null,), for (final option in options) (option,)],
        labelOf: (option) =>
            option.$1 == null ? context.l10n.all : labelOf(option.$1!),
      );
      if (picked != null) setState(() => onChanged(picked.$1));
    },
  );
}

class _HeirloomRow extends StatelessWidget {
  const _HeirloomRow({required this.heirloom, required this.onPressed});

  final Heirloom heirloom;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colorScheme;
    final text = context.textTheme;
    return AppPressable(
      onPressed: onPressed,
      child: AppCard(
        padding: AppSpacing.md,
        child: Row(
          spacing: AppSpacing.md,
          children: [
            AvatarWidget(
              asset: heirloom.image,
              size: 64,
              borderRadius: AppRadius.mdAll,
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: AppSpacing.xs,
                children: [
                  Text(heirloom.title, style: text.labelLarge),
                  Text(
                    '${heirloom.author} · '
                    '${l10n.generationValue(heirloom.generation)} · '
                    '${heirloom.date.dmy}',
                    style: text.bodySmall,
                  ),
                ],
              ),
            ),
            Icon(
              heirloom.type.icon,
              size: 20,
              color: colors.onSurfaceVariant,
              semanticLabel: heirloom.type.label(l10n),
            ),
          ],
        ),
      ),
    );
  }
}
