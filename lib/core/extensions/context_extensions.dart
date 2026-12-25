// Extension cho BuildContext: context.l10n, context.colorScheme, context.textTheme...

import 'package:flutter/widgets.dart';
import 'package:gia_toc_so/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart'
    show Brightness, ColorScheme, TextTheme, Theme, ThemeData;

extension ContextExtensions on BuildContext {
  /// Chuỗi đa ngôn ngữ.
  AppLocalizations get l10n => AppLocalizations.of(this);

  /// ThemeData.
  ThemeData get theme => Theme.of(this);

  /// TextTheme.
  TextTheme get textTheme => Theme.of(this).textTheme;

  /// Bộ màu của app (tự đổi sáng/tối).
  ColorScheme get colorScheme => Theme.of(this).colorScheme;

  /// Đang ở giao diện tối.
  bool get isDark => Theme.of(this).brightness == Brightness.dark;

  /// Kích thước màn hình.
  Size get screenSize => MediaQuery.sizeOf(this);
}
