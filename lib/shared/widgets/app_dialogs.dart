// Hộp thoại dùng chung.

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';

/// Báo tính năng chưa làm (Google, Apple, quét QR, tải ảnh...).
Future<void> showComingSoon(BuildContext context) => showCupertinoDialog<void>(
  context: context,
  builder: (context) => CupertinoAlertDialog(
    content: Text(context.l10n.comingSoon),
    actions: [
      CupertinoDialogAction(
        textStyle: TextStyle(color: context.highlightColor),
        onPressed: () => Navigator.of(context).pop(),
        child: Text(context.l10n.ok),
      ),
    ],
  ),
);

/// Hỏi lại trước khi làm, trả về true nếu người dùng đồng ý.
Future<bool> showConfirm(
  BuildContext context, {
  required String title,
  required String message,
  required String confirmLabel,
  bool destructive = false,
}) async {
  final confirmed = await showCupertinoDialog<bool>(
    context: context,
    builder: (context) => CupertinoAlertDialog(
      title: Text(title),
      content: Text(message),
      actions: [
        CupertinoDialogAction(
          textStyle: TextStyle(color: context.highlightColor),
          onPressed: () => Navigator.of(context).pop(false),
          child: Text(context.l10n.cancel),
        ),
        CupertinoDialogAction(
          isDestructiveAction: destructive,
          textStyle: destructive
              ? null
              : TextStyle(color: context.highlightColor),
          onPressed: () => Navigator.of(context).pop(true),
          child: Text(confirmLabel),
        ),
      ],
    ),
  );
  return confirmed ?? false;
}
