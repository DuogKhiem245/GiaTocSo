import 'package:flutter/widgets.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_colors.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:material_ui/material_ui.dart' show Icons;

class ForgotPasswordHeader extends StatelessWidget {
  const ForgotPasswordHeader({super.key});

  @override
  Widget build(BuildContext context) => Column(
    children: [
      Container(
        width: 72,
        height: 72,
        decoration: BoxDecoration(
          color: context.colorScheme.primaryContainer,
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.accent),
        ),
        child: Icon(
          Icons.lock_reset,
          size: 32,
          color: context.colorScheme.primary,
        ),
      ),
      AppGap.vMd,
      Text(
        context.l10n.recoverTitle,
        textAlign: TextAlign.center,
        style: context.textTheme.headlineLarge,
      ),
      AppGap.vXs,
      Text(
        context.l10n.recoverSubtitle,
        textAlign: TextAlign.center,
        style: context.textTheme.bodyMedium!.copyWith(
          color: context.colorScheme.onSurfaceVariant,
        ),
      ),
    ],
  );
}
