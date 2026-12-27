// Tiêu đề một mục trong trang, kèm chữ bấm được bên phải ("Tất cả"...).

import 'package:flutter/widgets.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';

import 'app_text_button.dart';

class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.title,
    this.action,
    this.onAction,
  });

  final String title;
  final String? action;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) => Row(
    spacing: AppSpacing.sm,
    children: [
      Expanded(child: Text(title, style: context.textTheme.titleMedium)),
      if (action != null)
        AppTextButton(
          label: action!,
          color: context.highlightColor,
          minHeight: 32,
          onPressed: onAction!,
        ),
    ],
  );
}
