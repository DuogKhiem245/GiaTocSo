import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gia_toc_so/core/constants/assets_path.dart';

import '../models/album.dart';
import '../models/heirloom.dart';

/// Dữ liệu album và kỷ vật. Bản mẫu: dữ liệu cố định, chưa nối máy chủ.
class AlbumRepository {
  // TODO: gọi API lấy album.
  List<Album> albums() => [
    Album(
      id: 'nha-tho',
      name: 'Ký ức Nhà thờ Dương Tộc',
      cover: AppAssets.ancestralHouse,
      count: 36,
      createdAt: DateTime(2026, 12, 1),
      creator: 'Dương Minh An',
      description: 'Hình ảnh nhà thờ tổ qua các lần trùng tu và lễ giỗ.',
    ),
    Album(
      id: 'to-tien',
      name: 'Ký ức tổ tiên',
      cover: AppAssets.memberMinh,
      count: 24,
      period: '1950–2026',
      createdAt: DateTime(2026, 1, 10),
      creator: 'Dương Minh An',
      description: 'Chân dung và câu chuyện về các bậc tiền nhân.',
    ),
    Album(
      id: 'hop-mat',
      name: 'Họp mặt gia đình',
      cover: AppAssets.familyGathering,
      count: 48,
      period: '2020–2026',
      createdAt: DateTime(2026, 2, 15),
      creator: 'Dương Minh An',
      description:
          'Tổng hợp những khoảnh khắc sum họp đầu xuân, lễ giỗ tổ và kỷ niệm '
          'ấm áp của 4 chi Dương Tộc tại Tiền Giang.',
    ),
    Album(
      id: 'gia-pha',
      name: 'Gia phả cổ',
      cover: AppAssets.oldGenealogy,
      count: 12,
      period: '1890–1985',
      createdAt: DateTime(2026, 3, 8),
      creator: 'Dương Quốc Hùng',
      description: 'Bản chép tay và bản sao gia phả qua các đời.',
    ),
    Album(
      id: 'nam-xua',
      name: 'Những năm tháng xưa',
      cover: AppAssets.oldHouse,
      count: 19,
      period: '1960–1995',
      createdAt: DateTime(2026, 5, 20),
      creator: 'Dương Thị Lan',
      description: 'Nếp nhà và làng quê ngày trước.',
    ),
  ];

  // TODO: gọi API lấy kỷ vật.
  List<Heirloom> heirlooms() => [
    Heirloom(
      id: 'dau-xuan',
      albumId: 'hop-mat',
      type: HeirloomType.photo,
      title: 'Đại gia đình đầu xuân 2026',
      image: AppAssets.familyGathering,
      author: 'Dương Thị Lan',
      date: DateTime(2026, 2, 17),
    ),
    Heirloom(
      id: 'ban-chep',
      albumId: 'gia-pha',
      type: HeirloomType.document,
      title: 'Bản chép gia phả đời 3',
      image: AppAssets.oldGenealogy,
      author: 'Dương Minh An',
      date: DateTime(2026, 3, 8),
      generation: 3,
      fileInfo: 'PDF · 5.1 MB',
    ),
    Heirloom(
      id: 'chuan-bi-tet',
      albumId: 'nha-tho',
      type: HeirloomType.photo,
      title: 'Chuẩn bị Tết Nguyên Đán tại nhà thờ tổ',
      image: AppAssets.ancestralHouse,
      author: 'Dương Thị Lan',
      date: DateTime(2026, 12, 14),
    ),
    Heirloom(
      id: 'banh-tet',
      albumId: 'hop-mat',
      type: HeirloomType.video,
      title: 'Gói bánh tét truyền thống',
      image: AppAssets.banhTet,
      author: 'Dương Thị Lan',
      date: DateTime(2026, 1, 28),
      duration: '03:45',
    ),
    Heirloom(
      id: 'so-luu-niem',
      albumId: 'hop-mat',
      type: HeirloomType.document,
      title: 'Sổ lưu niệm họp mặt 2026.pdf',
      image: AppAssets.oldGenealogy,
      author: 'Dương Quốc Hùng',
      date: DateTime(2026, 2, 20),
      generation: 5,
      fileInfo: 'PDF · 2.4 MB',
    ),
    Heirloom(
      id: 'nep-nha',
      albumId: 'nam-xua',
      type: HeirloomType.story,
      title: 'Nếp nhà xưa bên dòng sông Tiền',
      image: AppAssets.oldHouse,
      author: 'Dương Quốc Hùng',
      date: DateTime(2026, 5, 20),
      generation: 5,
    ),
  ];
}

final albumRepositoryProvider = Provider((ref) => AlbumRepository());
