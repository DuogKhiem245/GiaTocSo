import 'package:flutter/widgets.dart';
import 'package:gia_toc_so/core/constants/assets_path.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_colors.dart';
import 'package:gia_toc_so/core/theme/app_radius.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/shared/widgets/avatar_widget.dart';

/// Logo và lời chào ở đầu màn hình đăng nhập.
class SignInHeader extends StatelessWidget {
  const SignInHeader({super.key});

  @override
  Widget build(BuildContext context) => Column(
    children: [
      Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: AppColors.primaryDark,
          borderRadius: AppRadius.lgAll,
          border: Border.all(color: AppColors.accent),
        ),
        child: const AvatarWidget(asset: AppAssets.logo, size: 64),
      ),
      AppGap.vMd,
      Text(
        context.l10n.signInTitle,
        textAlign: TextAlign.center,
        style: context.textTheme.headlineLarge,
      ),
      AppGap.vXs,
      Text(
        context.l10n.signInSubtitle,
        textAlign: TextAlign.center,
        style: context.textTheme.bodyMedium!.copyWith(
          color: context.colorScheme.onSurfaceVariant,
        ),
      ),
    ],
  );
}
