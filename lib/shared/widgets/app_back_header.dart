// Đầu trang có nút quay lại, kèm tiêu đề và các nút bên phải nếu có.

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:material_ui/material_ui.dart' show Icons;

class AppBackHeader extends StatelessWidget {
  const AppBackHeader({
    super.key,
    this.title,
    this.subtitle,
    this.actions = const [],
  });

  final String? title;
  final String? subtitle;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) => Row(
    spacing: AppSpacing.sm,
    children: [
      CupertinoButton(
        padding: const EdgeInsets.only(left: 5),
        minimumSize: const Size(44, 48),
        alignment: Alignment.centerLeft,
        onPressed: () => Navigator.of(context).pop(),
        child: Icon(
          Icons.arrow_back,
          size: 22,
          color: context.colorScheme.onSurface,
          semanticLabel: context.l10n.back,
        ),
      ),
      if (title != null)
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title!, style: context.textTheme.titleLarge),
              if (subtitle != null)
                Text(subtitle!, style: context.textTheme.bodySmall),
            ],
          ),
        ),
      ...actions,
    ],
  );
}
