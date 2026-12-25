import 'package:flutter/widgets.dart';
import 'package:gia_toc_so/core/constants/assets_path.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_colors.dart';
import 'package:gia_toc_so/core/theme/app_radius.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/shared/widgets/avatar_widget.dart';

/// Logo, tên app và khẩu hiệu ở giữa màn hình splash.
class SplashBrand extends StatelessWidget {
  const SplashBrand({super.key});

  @override
  Widget build(BuildContext context) => Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: AppColors.primaryDark,
          borderRadius: AppRadius.xlAll,
          border: Border.all(color: AppColors.accent),
        ),
        child: const AvatarWidget(
          asset: AppAssets.logo,
          size: 104,
          borderRadius: AppRadius.lgAll,
        ),
      ),
      AppGap.vXl,
      Text(
        context.l10n.appTitle,
        textAlign: TextAlign.center,
        style: context.textTheme.displayLarge!.copyWith(
          color: AppColors.onPrimary,
        ),
      ),
      AppGap.vSm,
      Container(width: 32, height: 1, color: AppColors.accent),
      AppGap.vSm,
      Padding(
        padding: AppSpacing.pagePadding,
        child: Text(
          context.l10n.splashTagline,
          textAlign: TextAlign.center,
          style: context.textTheme.bodyLarge!.copyWith(
            color: AppColors.onPrimary,
          ),
        ),
      ),
    ],
  );
}
