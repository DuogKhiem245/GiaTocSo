// Screen 01 – Splash.

import 'package:adaptive_platform_ui/adaptive_platform_ui.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/storage/local_storage.dart';
import 'package:gia_toc_so/core/theme/app_colors.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/features/main_navigation/views/main_tabs_view.dart';
import 'package:material_ui/material_ui.dart';

import 'onboarding_view.dart';
import 'widgets/splash_brand.dart';
import 'widgets/splash_motifs.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 2800), () {
      if (!mounted) return;
      // Đã xem onboarding thì vào thẳng trang chủ.
      context.pushAndClear(
        LocalStorage.onboardingSeen
            ? const MainTabsView()
            : const OnboardingView(),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return AdaptiveScaffold(
      backgroundColor: context.colorScheme.primary,
      body: ColoredBox(
        color: CupertinoTheme.of(context).primaryColor,
        child: Stack(
          fit: StackFit.expand,
          children: [
            const SplashMotifs(),
            const Center(child: SplashBrand()),
            SafeArea(
              child: Align(
                alignment: Alignment.bottomCenter,
                child: Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.xl),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    spacing: AppSpacing.md,
                    children: [
                      const SizedBox.square(
                        dimension: 32,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: AppColors.onPrimary,
                          backgroundColor: AppColors.accent,
                        ),
                      ),
                      Text(
                        context.l10n.splashLoading,
                        style: context.textTheme.bodySmall!.copyWith(
                          color: AppColors.onPrimary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
