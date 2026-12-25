import 'package:adaptive_platform_ui/adaptive_platform_ui.dart';
import 'package:cupertino_ui/cupertino_ui.dart' show CupertinoTheme;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:foldable/foldable.dart';
import 'package:gia_toc_so/core/theme/app_theme.dart';
import 'package:gia_toc_so/features/onboarding/views/splash_view.dart';
import 'package:gia_toc_so/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const ProviderScope(child: MyApp()));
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
        materialLightTheme: AppTheme.light,
        materialDarkTheme: AppTheme.dark,
        cupertinoLightTheme: AppTheme.cupertinoLight,
        cupertinoDarkTheme: AppTheme.cupertinoDark,
        // Trên iOS AdaptiveApp dùng CupertinoApp, nên gắn thêm Theme Material
        // để context.colorScheme và context.textTheme có đúng màu, chữ.
        builder: (context, child) {
          final dark =
              MediaQuery.platformBrightnessOf(context) == Brightness.dark;
          return Theme(
            data: dark ? AppTheme.dark : AppTheme.light,
            child: CupertinoTheme(
              data: dark ? AppTheme.cupertinoDark : AppTheme.cupertinoLight,
              child: child!,
            ),
          );
        },
        home: const SplashView(),
      ),
    );
  }
}
