import 'package:flutter/widgets.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/shared/widgets/app_text_button.dart';

/// Dòng chuyển giữa đăng nhập và đăng ký: "Chưa có tài khoản? Đăng ký".
class AuthSwitchRow extends StatelessWidget {
  const AuthSwitchRow({
    super.key,
    required this.question,
    required this.action,
    required this.onPressed,
  });

  final String question;
  final String action;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => Wrap(
    alignment: WrapAlignment.center,
    crossAxisAlignment: WrapCrossAlignment.center,
    spacing: AppSpacing.xs,
    children: [
      Text(
        question,
        style: context.textTheme.bodyMedium!.copyWith(
          color: context.colorScheme.onSurfaceVariant,
        ),
      ),
      AppTextButton(label: action, onPressed: onPressed),
    ],
  );
}
