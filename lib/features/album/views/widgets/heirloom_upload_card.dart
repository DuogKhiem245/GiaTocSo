import 'package:flutter/widgets.dart';
import 'package:gia_toc_so/core/constants/assets_path.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_radius.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/shared/widgets/app_card.dart';
import 'package:gia_toc_so/shared/widgets/app_dialogs.dart';
import 'package:gia_toc_so/shared/widgets/app_small_button.dart';
import 'package:material_ui/material_ui.dart' show Icons;

/// Xem trước ảnh, tiến độ tải lên và nút chụp/chọn ảnh.
/// Bản mẫu: ảnh và tiến độ cố định, chưa chọn ảnh thật được.
class HeirloomUploadCard extends StatelessWidget {
  const HeirloomUploadCard({super.key});

  static const double _progress = 0.75;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colorScheme;
    final text = context.textTheme;
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.md,
        children: [
          ClipRRect(
            borderRadius: AppRadius.mdAll,
            child: Image.asset(
              AppAssets.banhTet,
              height: 160,
              fit: BoxFit.cover,
            ),
          ),
          Row(
            spacing: AppSpacing.sm,
            children: [
              Expanded(child: Text(l10n.uploading, style: text.bodySmall)),
              Text('${(_progress * 100).round()}%', style: text.labelMedium),
            ],
          ),
          ClipRRect(
            borderRadius: AppRadius.fullAll,
            child: Container(
              height: 6,
              color: colors.primaryContainer,
              alignment: Alignment.centerLeft,
              child: FractionallySizedBox(
                widthFactor: _progress,
                child: ColoredBox(
                  color: context.highlightColor,
                  child: const SizedBox.expand(),
                ),
              ),
            ),
          ),
          Row(
            spacing: AppSpacing.md,
            children: [
              Expanded(
                child: AppSmallButton(
                  label: l10n.takePhoto,
                  icon: Icons.photo_camera_outlined,
                  onPressed: () => showComingSoon(context),
                ),
              ),
              Expanded(
                child: AppSmallButton(
                  label: l10n.photoLibrary,
                  icon: Icons.photo_library_outlined,
                  onPressed: () => showComingSoon(context),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
