import 'package:flutter/widgets.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_colors.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/shared/widgets/app_button.dart';
import 'package:gia_toc_so/shared/widgets/app_card.dart';
import 'package:gia_toc_so/shared/widgets/app_dialogs.dart';
import 'package:material_ui/material_ui.dart' show Icons;

/// Chọn ảnh gia huy cho gia tộc.
class CrestUploadCard extends StatelessWidget {
  const CrestUploadCard({super.key});

  @override
  Widget build(BuildContext context) => AppCard(
    child: Column(
      children: [
        Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            color: context.colorScheme.primaryContainer,
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.accent),
          ),
          child: Icon(
            Icons.add_photo_alternate_outlined,
            size: 32,
            color: context.colorScheme.primary,
          ),
        ),
        AppGap.vMd,
        Text(
          context.l10n.crestTitle,
          textAlign: TextAlign.center,
          style: context.textTheme.labelLarge,
        ),
        AppGap.vXs,
        Text(
          context.l10n.crestHint,
          textAlign: TextAlign.center,
          style: context.textTheme.bodySmall,
        ),
        AppGap.vMd,
        AppButton(
          label: context.l10n.uploadPhoto,
          icon: Icons.upload,
          outlined: true,
          compact: true,
          onPressed: () => showComingSoon(context),
        ),
      ],
    ),
  );
}
