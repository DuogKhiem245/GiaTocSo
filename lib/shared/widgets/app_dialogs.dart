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
        onPressed: () => Navigator.of(context).pop(),
        child: Text(context.l10n.ok),
      ),
    ],
  ),
);
