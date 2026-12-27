// Nút tròn chỉ có icon: thông báo, thêm, chia sẻ...

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';

class AppIconButton extends StatelessWidget {
  const AppIconButton({
    super.key,
    required this.icon,
    required this.label,
    required this.onPressed,
    this.filled = false,
  });

  final IconData icon;

  /// Tên nút cho trình đọc màn hình.
  final String label;
  final VoidCallback onPressed;

  /// Nền primary cho nút chính.
  final bool filled;

  @override
  Widget build(BuildContext context) {
    final colors = context.colorScheme;
    return CupertinoButton(
      padding: EdgeInsets.zero,
      onPressed: onPressed,
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: filled ? colors.primary : colors.surface,
          shape: BoxShape.circle,
          border: filled ? null : Border.all(color: colors.outline),
        ),
        child: Icon(
          icon,
          size: 22,
          color: filled ? colors.onPrimary : colors.onSurface,
          semanticLabel: label,
        ),
      ),
    );
  }
}
