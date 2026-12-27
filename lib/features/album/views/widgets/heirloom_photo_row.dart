import 'package:flutter/widgets.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/shared/widgets/app_pressable.dart';
import 'package:gia_toc_so/shared/widgets/avatar_widget.dart';

import '../../models/heirloom.dart';
import '../photo_viewer_view.dart';

/// Vài ảnh nằm cạnh nhau, chạm vào để xem toàn màn hình.
class HeirloomPhotoRow extends StatelessWidget {
  const HeirloomPhotoRow({super.key, required this.photos});

  final List<Heirloom> photos;

  @override
  Widget build(BuildContext context) => Row(
    spacing: AppSpacing.md,
    children: [
      for (final (index, photo) in photos.indexed)
        Expanded(
          child: AppPressable(
            onPressed: () => context.push(
              PhotoViewerView(photos: photos, initialIndex: index),
            ),
            child: AspectRatio(
              aspectRatio: 1.6,
              child: AvatarWidget(asset: photo.image, size: double.infinity),
            ),
          ),
        ),
    ],
  );
}
