// Extension cho BuildContext: context.l10n, context.colorScheme, context.textTheme...

import 'package:cupertino_ui/cupertino_ui.dart' show CupertinoPageRoute;
import 'package:flutter/widgets.dart';
import 'package:gia_toc_so/core/theme/app_colors.dart';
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

  /// Màu cho chữ và icon nhấn. Bản tối dùng vàng đồng vì primary quá tối,
  /// khó đọc trên nền tối.
  Color get highlightColor => isDark ? AppColors.accent : colorScheme.primary;

  /// Đang ở giao diện tối.
  bool get isDark => Theme.of(this).brightness == Brightness.dark;

  /// Kích thước màn hình.
  Size get screenSize => MediaQuery.sizeOf(this);

  /// Mở màn hình mới.
  void push(Widget page) =>
      Navigator.of(this).push<void>(CupertinoPageRoute(builder: (_) => page));

  /// Mở màn hình mới và bỏ hết các màn hình trước đó.
  void pushAndClear(Widget page) => Navigator.of(this).pushAndRemoveUntil<void>(
    CupertinoPageRoute(builder: (_) => page),
    (_) => false,
  );
}
