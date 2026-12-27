// Screen 22 – Chi tiết album.

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/core/utils/date_utils.dart';
import 'package:gia_toc_so/shared/widgets/app_back_header.dart';
import 'package:gia_toc_so/shared/widgets/app_card.dart';
import 'package:gia_toc_so/shared/widgets/app_dialogs.dart';
import 'package:gia_toc_so/shared/widgets/app_icon_button.dart';
import 'package:gia_toc_so/shared/widgets/app_image_card.dart';
import 'package:gia_toc_so/shared/widgets/app_page.dart';
import 'package:gia_toc_so/shared/widgets/section_header.dart';
import 'package:material_ui/material_ui.dart' show Icons;

import '../models/heirloom.dart';
import '../viewmodels/albums_view_model.dart';
import 'widgets/album_info_card.dart';
import 'widgets/document_card.dart';
import 'widgets/heirloom_labels.dart';

class AlbumDetailView extends ConsumerWidget {
  const AlbumDetailView({super.key, required this.albumId});

  final String albumId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final state = ref.watch(albumsViewModelProvider);
    final album = state.albums.firstWhere((album) => album.id == albumId);
    final heirlooms = [
      for (final heirloom in state.heirlooms)
        if (heirloom.albumId == albumId) heirloom,
    ];
    bool isMedia(Heirloom item) =>
        item.type == HeirloomType.photo || item.type == HeirloomType.video;
    final media = heirlooms.where(isMedia).toList();
    final documents = heirlooms.where((item) => !isMedia(item)).toList();
    return AppPage(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.lg,
        children: [
          AppBackHeader(
            title: l10n.albumDetail,
            actions: [
              AppIconButton(
                icon: Icons.share_outlined,
                label: l10n.share,
                onPressed: () => showComingSoon(context),
              ),
              AppIconButton(
                icon: Icons.more_horiz,
                label: l10n.more,
                onPressed: () => showComingSoon(context),
              ),
            ],
          ),
          AlbumInfoCard(album: album),
          if (heirlooms.isEmpty)
            AppCard(
              child: Text(
                l10n.noHeirlooms,
                textAlign: TextAlign.center,
                style: context.textTheme.bodySmall,
              ),
            ),
          if (media.isNotEmpty) ...[
            SectionHeader(title: l10n.photosAndVideos),
            AppTwoColumns(
              children: [
                for (final item in media)
                  AppImageCard(
                    asset: item.image,
                    imageHeight: 120,
                    title: item.title,
                    subtitle: '${item.author} · ${item.date.dmy}',
                    duration: item.duration,
                    onPressed: () => openHeirloom(context, item, media),
                  ),
              ],
            ),
          ],
          if (documents.isNotEmpty) ...[
            SectionHeader(title: l10n.attachments),
            for (final item in documents) DocumentCard(document: item),
          ],
          AppGap.vSm,
        ],
      ),
    );
  }
}
