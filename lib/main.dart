import 'package:adaptive_platform_ui/adaptive_platform_ui.dart';
import 'package:cupertino_ui/cupertino_ui.dart' show CupertinoTheme;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:foldable/foldable.dart';
import 'package:gia_toc_so/core/storage/local_storage.dart';
import 'package:gia_toc_so/core/theme/app_theme.dart';
import 'package:gia_toc_so/features/onboarding/views/splash_view.dart';
import 'package:gia_toc_so/features/settings/viewmodels/settings_view_model.dart';
import 'package:gia_toc_so/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await LocalStorage.init();
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsViewModelProvider);
    return FoldableProvider(
      child: AdaptiveApp(
        onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        locale: settings.language.locale, // null là theo máy
        themeMode: settings.themeMode,
        materialLightTheme: AppTheme.light,
        materialDarkTheme: AppTheme.dark,
        cupertinoLightTheme: AppTheme.cupertinoLight,
        cupertinoDarkTheme: AppTheme.cupertinoDark,
        // Trên iOS AdaptiveApp dùng CupertinoApp, nên gắn thêm Theme Material
        // để context.colorScheme và context.textTheme có đúng màu, chữ.
        builder: (context, child) {
          final media = MediaQuery.of(context);
          final brightness = switch (settings.themeMode) {
            ThemeMode.system => media.platformBrightness,
            ThemeMode.light => Brightness.light,
            ThemeMode.dark => Brightness.dark,
          };
          final dark = brightness == Brightness.dark;
          // Cỡ chữ của máy nhân thêm cỡ chữ chọn trong Cài đặt.
          final textScale =
              media.textScaler.scale(16) / 16 * settings.textSize.scale;
          return MediaQuery(
            data: media.copyWith(
              platformBrightness: brightness,
              textScaler: TextScaler.linear(textScale),
            ),
            child: Theme(
              data: dark ? AppTheme.dark : AppTheme.light,
              child: CupertinoTheme(
                data: dark ? AppTheme.cupertinoDark : AppTheme.cupertinoLight,
                child: child!,
              ),
            ),
          );
        },
        home: const SplashView(),
      ),
    );
  }
}
