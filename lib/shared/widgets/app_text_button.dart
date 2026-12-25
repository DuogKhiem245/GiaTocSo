// Chữ bấm được, màu primary: "Quên mật khẩu?", "Đăng ký"...

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';

class AppTextButton extends StatelessWidget {
  const AppTextButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.color,
    this.minHeight = 44,
  });

  final String label;
  final VoidCallback onPressed;
  final Color? color;
  final double minHeight;

  @override
  Widget build(BuildContext context) => CupertinoButton(
    padding: EdgeInsets.zero,
    minimumSize: Size(0, minHeight),
    onPressed: onPressed,
    child: Text(
      label,
      style: context.textTheme.labelMedium!.copyWith(
        color: color ?? context.colorScheme.primary,
      ),
    ),
  );
}
