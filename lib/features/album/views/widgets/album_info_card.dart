import 'package:flutter/widgets.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_radius.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/core/utils/date_utils.dart';
import 'package:gia_toc_so/shared/widgets/app_badge.dart';
import 'package:gia_toc_so/shared/widgets/app_card.dart';
import 'package:gia_toc_so/shared/widgets/app_small_button.dart';
import 'package:material_ui/material_ui.dart' show Icons;

import '../../models/album.dart';
import '../add_heirloom_view.dart';

/// Ảnh bìa, tên, giới thiệu album và nút thêm kỷ vật.
class AlbumInfoCard extends StatelessWidget {
  const AlbumInfoCard({super.key, required this.album});

  final Album album;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final text = context.textTheme;
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.md,
        children: [
          ClipRRect(
            borderRadius: AppRadius.mdAll,
            child: Image.asset(album.cover, height: 180, fit: BoxFit.cover),
          ),
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            runSpacing: AppSpacing.sm,
            children: [
              Text(l10n.createdOn(album.createdAt.dmy), style: text.bodySmall),
              AppBadge(label: l10n.heirloomCount(album.count), filled: true),
            ],
          ),
          Text(album.name, style: text.headlineLarge),
          if (album.description.isNotEmpty)
            Text(album.description, style: text.bodyMedium),
          Container(height: 1, color: context.colorScheme.outline),
          Row(
            spacing: AppSpacing.md,
            children: [
              Expanded(
                child: Text(
                  l10n.createdBy(album.creator),
                  style: text.bodySmall,
                ),
              ),
              AppSmallButton(
                label: l10n.addHeirloom,
                icon: Icons.add,
                filled: true,
                onPressed: () =>
                    context.push(AddHeirloomView(albumId: album.id)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
