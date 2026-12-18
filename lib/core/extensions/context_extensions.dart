// Extension cho BuildContext để viết ngắn gọn hơn.
// Ví dụ: context.theme, context.size, context.l10n.
//
//   Text(context.l10n.welcome)          // chuỗi theo ngôn ngữ hiện tại
//   context.textTheme.bodyLarge         // kiểu chữ của theme
//   context.colorScheme.primary         // màu của theme
//   context.screenSize.width            // kích thước màn hình

import 'package:flutter/widgets.dart';
import 'package:gia_toc_so/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart'
    show ColorScheme, TextTheme, Theme, ThemeData;

extension ContextExtensions on BuildContext {
  /// Chuỗi đa ngôn ngữ: context.l10n.welcome, context.l10n.memberCount(3)...
  AppLocalizations get l10n => AppLocalizations.of(this);

  /// ThemeData hiện tại.
  ThemeData get theme => Theme.of(this);

  /// TextTheme của theme hiện tại.
  TextTheme get textTheme => Theme.of(this).textTheme;

  /// ColorScheme của theme hiện tại.
  ColorScheme get colorScheme => Theme.of(this).colorScheme;

  /// Kích thước màn hình (logical px).
  Size get screenSize => MediaQuery.sizeOf(this);
}
