// Ô ghi chú có icon: lưu ý, nhắc nhở.

import 'package:flutter/widgets.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_radius.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';

class AppNote extends StatelessWidget {
  const AppNote({
    super.key,
    required this.icon,
    required this.text,
    this.color,
  });

  final IconData icon;
  final String text;

  /// Màu icon.
  final Color? color;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(AppSpacing.md),
    decoration: BoxDecoration(
      color: context.theme.scaffoldBackgroundColor,
      borderRadius: AppRadius.mdAll,
      border: Border.all(color: context.colorScheme.outline),
    ),
    child: Row(
      spacing: AppSpacing.sm,
      children: [
        Icon(
          icon,
          size: 18,
          color: color ?? context.colorScheme.onSurfaceVariant,
        ),
        Expanded(child: Text(text, style: context.textTheme.bodySmall)),
      ],
    ),
  );
}
