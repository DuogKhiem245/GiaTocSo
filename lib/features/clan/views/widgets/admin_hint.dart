import 'package:flutter/widgets.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_radius.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:material_ui/material_ui.dart' show Icons;

/// Nhắc rằng người tạo sẽ là quản trị viên.
class AdminHint extends StatelessWidget {
  const AdminHint({super.key});

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(AppSpacing.md),
    decoration: BoxDecoration(
      color: context.colorScheme.primaryContainer,
      borderRadius: AppRadius.mdAll,
    ),
    child: Row(
      spacing: AppSpacing.md,
      children: [
        Icon(
          Icons.admin_panel_settings_outlined,
          size: 22,
          color: context.colorScheme.onSurface,
        ),
        Expanded(
          child: Text(
            context.l10n.adminHint,
            style: context.textTheme.bodySmall!.copyWith(
              color: context.colorScheme.onSurface,
            ),
          ),
        ),
      ],
    ),
  );
}
