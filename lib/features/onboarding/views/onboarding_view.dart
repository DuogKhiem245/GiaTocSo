// Screen 02, 03, 04 – Onboarding, vuốt ngang qua ba trang.

import 'package:adaptive_platform_ui/adaptive_platform_ui.dart';
import 'package:flutter/widgets.dart';
import 'package:gia_toc_so/core/constants/assets_path.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/storage/local_storage.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/features/main_navigation/views/main_tabs_view.dart';
import 'package:gia_toc_so/shared/widgets/app_button.dart';
import 'package:material_ui/material_ui.dart' show Icons;

import 'widgets/onboarding_dots.dart';
import 'widgets/onboarding_header.dart';
import 'widgets/onboarding_page.dart';

class OnboardingView extends StatefulWidget {
  const OnboardingView({super.key});

  @override
  State<OnboardingView> createState() => _OnboardingViewState();
}

class _OnboardingViewState extends State<OnboardingView> {
  final _pageController = PageController();
  int _index = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  // Tạm bỏ qua đăng nhập, vào thẳng trang chủ.
  void _finish() {
    LocalStorage.setOnboardingSeen();
    context.pushAndClear(const MainTabsView());
  }

  void _next() => _pageController.nextPage(
    duration: const Duration(milliseconds: 300),
    curve: Curves.easeInOut,
  );

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final pages = [
      OnboardingPage(
        image: AppAssets.onboarding1,
        title: l10n.onboardingTitle1,
        body: l10n.onboardingBody1,
      ),
      OnboardingPage(
        image: AppAssets.onboarding2,
        title: l10n.onboardingTitle2,
        body: l10n.onboardingBody2,
      ),
      OnboardingPage(
        image: AppAssets.onboarding3,
        title: l10n.onboardingTitle3,
        body: l10n.onboardingBody3,
      ),
    ];
    final isLast = _index == pages.length - 1;

    return AdaptiveScaffold(
      backgroundColor: context.theme.scaffoldBackgroundColor,
      body: SafeArea(
        minimum: const EdgeInsets.only(bottom: AppSpacing.xl),
        child: Column(
          children: [
            Padding(
              padding: AppSpacing.pagePadding,
              child: OnboardingHeader(
                index: _index,
                count: pages.length,
                onSkip: isLast ? null : _finish,
              ),
            ),
            Expanded(
              child: PageView(
                controller: _pageController,
                onPageChanged: (index) => setState(() => _index = index),
                children: pages,
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: AppSpacing.xl),
              child: OnboardingDots(index: _index, count: pages.length),
            ),
            Container(
              width: double.infinity,
              constraints: const BoxConstraints(maxWidth: 560),
              padding: AppSpacing.pagePadding,
              child: AppButton(
                label: isLast ? l10n.start : l10n.next,
                trailingIcon: isLast ? null : Icons.arrow_forward,
                onPressed: isLast ? _finish : _next,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
