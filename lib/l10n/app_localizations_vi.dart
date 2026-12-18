// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get appTitle => 'Gia Tộc Số';

  @override
  String get welcome => 'Chào mừng đến với Gia Tộc Số';

  @override
  String get language => 'Ngôn ngữ';

  @override
  String memberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count thành viên',
      zero: 'Chưa có thành viên',
    );
    return '$_temp0';
  }
}
