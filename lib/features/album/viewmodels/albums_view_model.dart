import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gia_toc_so/core/constants/assets_path.dart';
import 'package:gia_toc_so/features/settings/viewmodels/profile_view_model.dart';

import '../models/album.dart';
import '../models/heirloom.dart';
import '../repositories/album_repository.dart';

typedef AlbumsState = ({List<Album> albums, List<Heirloom> heirlooms});

/// Các album và kỷ vật của gia tộc. Album đầu tiên là album nổi bật.
class AlbumsViewModel extends Notifier<AlbumsState> {
  @override
  AlbumsState build() {
    final repository = ref.read(albumRepositoryProvider);
    return (albums: repository.albums(), heirlooms: repository.heirlooms());
  }

  void createAlbum(String name) {
    final album = Album(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      name: name,
      cover: AppAssets.oldGenealogy,
      createdAt: DateTime.now(),
      creator: ref.read(profileViewModelProvider).name,
    );
    state = (albums: [...state.albums, album], heirlooms: state.heirlooms);
  }

  void addHeirloom(Heirloom heirloom) => state = (
    albums: [
      for (final album in state.albums)
        album.id == heirloom.albumId ? album.addOne() : album,
    ],
    heirlooms: [heirloom, ...state.heirlooms],
  );
}

final albumsViewModelProvider = NotifierProvider<AlbumsViewModel, AlbumsState>(
  AlbumsViewModel.new,
);
