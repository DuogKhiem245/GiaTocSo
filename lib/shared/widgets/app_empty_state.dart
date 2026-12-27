// Thông báo khi chưa có dữ liệu, kèm nút nếu có việc cần làm.

import 'package:flutter/widgets.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';

import 'app_icon_box.dart';
import 'app_small_button.dart';

class AppEmptyState extends StatelessWidget {
  const AppEmptyState({
    super.key,
    required this.icon,
    required this.title,
    required this.body,
    this.action,
    this.onAction,
  });

  final IconData icon;
  final String title;
  final String body;

  /// Tên nút, null là không có nút.
  final String? action;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final text = context.textTheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xxl),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: AppSpacing.md,
        children: [
          AppIconBox(icon: icon, size: 64),
          Text(title, textAlign: TextAlign.center, style: text.titleMedium),
          Text(body, textAlign: TextAlign.center, style: text.bodySmall),
          if (action != null)
            AppSmallButton(label: action!, filled: true, onPressed: onAction!),
        ],
      ),
    );
  }
}
