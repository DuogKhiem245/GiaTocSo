import 'package:flutter/widgets.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/l10n/app_localizations.dart';
import 'package:gia_toc_so/shared/widgets/app_dialogs.dart';
import 'package:material_ui/material_ui.dart' show Icons;

import '../../models/album.dart';
import '../../models/heirloom.dart';
import '../photo_viewer_view.dart';

/// Tên và icon của loại kỷ vật.
extension HeirloomTypeLabel on HeirloomType {
  String label(AppLocalizations l10n) => switch (this) {
    HeirloomType.photo => l10n.typePhoto,
    HeirloomType.video => l10n.typeVideo,
    HeirloomType.document => l10n.typeDocument,
    HeirloomType.story => l10n.typeStory,
  };

  IconData get icon => switch (this) {
    HeirloomType.photo => Icons.image_outlined,
    HeirloomType.video => Icons.videocam_outlined,
    HeirloomType.document => Icons.description_outlined,
    HeirloomType.story => Icons.menu_book_outlined,
  };
}

extension AlbumLabel on Album {
  /// "24 kỷ vật · 1950–2026"
  String subtitle(AppLocalizations l10n) =>
      [l10n.heirloomCount(count), if (period.isNotEmpty) period].join(' · ');
}

/// Mở một kỷ vật: ảnh xem toàn màn hình, loại khác chưa làm.
void openHeirloom(
  BuildContext context,
  Heirloom heirloom,
  List<Heirloom> heirlooms,
) {
  if (heirloom.type != HeirloomType.photo) {
    showComingSoon(context);
    return;
  }
  final photos = heirlooms
      .where((item) => item.type == HeirloomType.photo)
      .toList();
  context.push(
    PhotoViewerView(photos: photos, initialIndex: photos.indexOf(heirloom)),
  );
}
