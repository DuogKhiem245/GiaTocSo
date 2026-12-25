// Screen 01 – Splash.

import 'package:adaptive_platform_ui/adaptive_platform_ui.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_colors.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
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
    Future.delayed(const Duration(milliseconds: 1800), () {
      if (mounted) context.pushAndClear(const OnboardingView());
    });
  }

  @override
  Widget build(BuildContext context) {
    return AdaptiveScaffold(
      backgroundColor: AppColors.primary,
      body: ColoredBox(
        color: AppColors.primary,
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
