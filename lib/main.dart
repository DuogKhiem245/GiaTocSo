import 'package:adaptive_platform_ui/adaptive_platform_ui.dart';
import 'package:foldable/foldable.dart';
import 'package:gia_toc_so/features/theme_preview/theme_preview_page.dart';
import 'package:gia_toc_so/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return FoldableProvider(
      child: AdaptiveApp(
        onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        themeMode: ThemeMode.system, // theo máy
        home: const ThemePreviewPage(),
      ),
    );
  }
}
