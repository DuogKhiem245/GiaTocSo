// Các dòng "nhãn – giá trị" có vạch ngăn. Dòng trống thì bỏ qua.

import 'package:flutter/widgets.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';

class AppInfoRows extends StatelessWidget {
  const AppInfoRows({super.key, required this.rows});

  final List<(String label, String value)> rows;

  @override
  Widget build(BuildContext context) {
    final text = context.textTheme;
    final shown = [
      for (final row in rows)
        if (row.$2.isNotEmpty) row,
    ];
    return Column(
      children: [
        for (final (index, (label, value)) in shown.indexed) ...[
          if (index > 0)
            Container(
              height: 1,
              margin: const EdgeInsets.symmetric(vertical: AppSpacing.md),
              color: context.colorScheme.outline,
            ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: AppSpacing.lg,
            children: [
              Text(label, style: text.bodySmall),
              Expanded(
                child: Text(
                  value,
                  textAlign: TextAlign.end,
                  style: text.labelMedium,
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }
}
