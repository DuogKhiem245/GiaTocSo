// Screen 25 – Nhà thờ tổ.

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/features/album/models/heirloom.dart';
import 'package:gia_toc_so/features/album/viewmodels/albums_view_model.dart';
import 'package:gia_toc_so/features/album/views/widgets/heirloom_photo_row.dart';
import 'package:gia_toc_so/shared/widgets/app_back_header.dart';
import 'package:gia_toc_so/shared/widgets/app_choices.dart';
import 'package:gia_toc_so/shared/widgets/app_dialogs.dart';
import 'package:gia_toc_so/shared/widgets/app_empty_state.dart';
import 'package:gia_toc_so/shared/widgets/app_icon_button.dart';
import 'package:gia_toc_so/shared/widgets/app_info_rows.dart';
import 'package:gia_toc_so/shared/widgets/app_page.dart';
import 'package:gia_toc_so/shared/widgets/app_section_card.dart';
import 'package:material_ui/material_ui.dart' show Icons;

import '../viewmodels/heritage_view_model.dart';
import 'widgets/hall_caretaker_card.dart';
import 'widgets/hall_cover_card.dart';

class AncestralHallView extends ConsumerStatefulWidget {
  const AncestralHallView({super.key});

  @override
  ConsumerState<AncestralHallView> createState() => _AncestralHallViewState();
}

class _AncestralHallViewState extends ConsumerState<AncestralHallView> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final text = context.textTheme;
    final halls = ref.watch(ancestralHallsProvider);
    final hall = halls.elementAtOrNull(_index);
    // TODO: chỉ lấy ảnh chụp tại nhà thờ này.
    final photos = ref
        .watch(albumsViewModelProvider)
        .heirlooms
        .where((heirloom) => heirloom.type == HeirloomType.photo)
        .take(2)
        .toList();
    return AppPage(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.lg,
        children: [
          AppBackHeader(
            title: l10n.shortcutTemple,
            actions: [
              AppIconButton(
                icon: Icons.edit_outlined,
                label: l10n.editHall,
                onPressed: () => showComingSoon(context),
              ),
            ],
          ),
          if (hall == null)
            AppEmptyState(
              icon: Icons.account_balance,
              title: l10n.noHallTitle,
              body: l10n.noHallBody,
            )
          else ...[
            if (halls.length > 1)
              AppChoices(
                values: [for (var i = 0; i < halls.length; i++) i],
                labelOf: (index) => halls[index].shortName,
                selected: _index,
                onSelected: (index) => setState(() => _index = index),
              ),
            HallCoverCard(hall: hall),
            HallCaretakerCard(hall: hall),
            if (hall.rituals.isNotEmpty)
              AppSectionCard(
                title: l10n.ritualSchedule,
                children: [
                  AppInfoRows(
                    rows: [
                      for (final ritual in hall.rituals)
                        (ritual.name, ritual.date),
                    ],
                  ),
                ],
              ),
            if (hall.rules.isNotEmpty)
              AppSectionCard(
                title: l10n.visitorRules,
                spacing: AppSpacing.sm,
                children: [
                  for (final rule in hall.rules)
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: AppSpacing.sm,
                      children: [
                        Text('•', style: text.bodyMedium),
                        Expanded(child: Text(rule, style: text.bodyMedium)),
                      ],
                    ),
                ],
              ),
            if (photos.isNotEmpty)
              AppSectionCard(
                title: l10n.hallPhotos,
                spacing: AppSpacing.md,
                children: [HeirloomPhotoRow(photos: photos)],
              ),
          ],
          AppGap.vSm,
        ],
      ),
    );
  }
}
