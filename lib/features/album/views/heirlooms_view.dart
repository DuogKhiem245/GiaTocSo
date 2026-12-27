// Screen 21 – Kho kỷ vật.

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/shared/widgets/app_choices.dart';
import 'package:gia_toc_so/shared/widgets/app_icon_button.dart';
import 'package:gia_toc_so/shared/widgets/app_image_card.dart';
import 'package:gia_toc_so/shared/widgets/app_sheets.dart';
import 'package:gia_toc_so/shared/widgets/app_tab_page.dart';
import 'package:gia_toc_so/shared/widgets/section_header.dart';
import 'package:material_ui/material_ui.dart' show Icons;

import '../models/heirloom.dart';
import '../viewmodels/albums_view_model.dart';
import 'add_heirloom_view.dart';
import 'album_detail_view.dart';
import 'widgets/heirloom_labels.dart';
import 'widgets/recent_heirlooms.dart';

class HeirloomsView extends ConsumerStatefulWidget {
  const HeirloomsView({super.key});

  @override
  ConsumerState<HeirloomsView> createState() => _HeirloomsViewState();
}

class _HeirloomsViewState extends ConsumerState<HeirloomsView> {
  /// Null là tất cả.
  HeirloomType? _type;
  bool _searching = false;
  String _query = '';

  void _toggleSearch() => setState(() {
    _searching = !_searching;
    _query = '';
  });

  Future<void> _createAlbum() async {
    final l10n = context.l10n;
    final name = await showTextSheet(
      context,
      title: l10n.newAlbum,
      label: l10n.albumName,
      hint: l10n.newAlbumHint,
      buttonLabel: l10n.createAlbum,
    );
    if (name != null) {
      ref.read(albumsViewModelProvider.notifier).createAlbum(name);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final (:albums, :heirlooms) = ref.watch(albumsViewModelProvider);
    final query = _query.trim().toLowerCase();
    bool matches(String title) => title.toLowerCase().contains(query);
    // Đang lọc hoặc tìm thì chỉ hiện những gì khớp.
    final filtering = _type != null || query.isNotEmpty;
    final shownAlbums = [
      for (final album in filtering ? albums : albums.skip(1))
        if (_type == null && matches(album.name)) album,
    ];
    return AppTabPage(
      children: [
        AppTabHeader(
          title: l10n.heirloomStore,
          subtitle: l10n.heirloomStoreSubtitle,
          actions: [
            AppIconButton(
              icon: _searching ? Icons.close : Icons.search,
              label: _searching ? l10n.close : l10n.search,
              onPressed: _toggleSearch,
            ),
            AppIconButton(
              icon: Icons.add,
              label: l10n.addHeirloom,
              filled: true,
              onPressed: () => context.push(const AddHeirloomView()),
            ),
          ],
        ),
        if (_searching)
          CupertinoSearchTextField(
            autofocus: true,
            placeholder: l10n.search,
            style: context.textTheme.bodyMedium,
            onChanged: (value) => setState(() => _query = value),
          ),
        if (!filtering)
          AppImageCard(
            asset: albums.first.cover,
            imageHeight: 168,
            title: albums.first.name,
            subtitle:
                '${l10n.featuredAlbum} · '
                '${l10n.heirloomCount(albums.first.count)}',
            onPressed: () =>
                context.push(AlbumDetailView(albumId: albums.first.id)),
          ),
        AppChoices<HeirloomType?>(
          values: const [null, ...HeirloomType.values],
          labelOf: (type) => type?.label(l10n) ?? l10n.all,
          selected: _type,
          onSelected: (type) => setState(() => _type = type),
        ),
        if (!filtering || shownAlbums.isNotEmpty) ...[
          SectionHeader(
            title: l10n.familyCollections,
            action: l10n.createAlbum,
            onAction: _createAlbum,
          ),
          AppTwoColumns(
            children: [
              for (final album in shownAlbums)
                AppImageCard(
                  asset: album.cover,
                  title: album.name,
                  subtitle: album.subtitle(l10n),
                  onPressed: () =>
                      context.push(AlbumDetailView(albumId: album.id)),
                ),
            ],
          ),
        ],
        SectionHeader(title: filtering ? l10n.heirlooms : l10n.recentHeirlooms),
        RecentHeirlooms(
          heirlooms: [
            for (final heirloom in heirlooms)
              if ((_type == null || heirloom.type == _type) &&
                  matches(heirloom.title))
                heirloom,
          ],
        ),
        AppGap.vSm,
      ],
    );
  }
}
