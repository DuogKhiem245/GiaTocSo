// Screen 27 – Chi tiết mộ phần.

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/features/event/viewmodels/events_view_model.dart';
import 'package:gia_toc_so/features/event/views/widgets/event_labels.dart';
import 'package:gia_toc_so/features/member/models/member.dart';
import 'package:gia_toc_so/features/member/viewmodels/members_view_model.dart';
import 'package:gia_toc_so/features/member/views/member_detail_view.dart';
import 'package:gia_toc_so/shared/widgets/app_back_header.dart';
import 'package:gia_toc_so/shared/widgets/app_badge.dart';
import 'package:gia_toc_so/shared/widgets/app_button.dart';
import 'package:gia_toc_so/shared/widgets/app_cover_card.dart';
import 'package:gia_toc_so/shared/widgets/app_dialogs.dart';
import 'package:gia_toc_so/shared/widgets/app_icon_button.dart';
import 'package:gia_toc_so/shared/widgets/app_info_rows.dart';
import 'package:gia_toc_so/shared/widgets/app_note.dart';
import 'package:gia_toc_so/shared/widgets/app_page.dart';
import 'package:gia_toc_so/shared/widgets/app_section_card.dart';
import 'package:gia_toc_so/shared/widgets/app_small_button.dart';
import 'package:material_ui/material_ui.dart' show Icons;

import '../models/grave.dart';
import 'memorial_view.dart';

class GraveDetailView extends ConsumerWidget {
  const GraveDetailView({super.key, required this.grave});

  final Grave grave;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final text = context.textTheme;
    final anniversary = ref.watch(anniversaryProvider(grave.name));
    // Hồ sơ có thể đã bị xóa khỏi gia phả.
    final member = ref.watch(membersViewModelProvider).byId(grave.memberId);
    final careRows = [
      (l10n.buriedOn, grave.buriedOn),
      (l10n.yearlyAnniversary, anniversary?.lunarText(l10n) ?? ''),
      (l10n.lastRepair, grave.lastRepair),
    ];
    final hasCareInfo =
        grave.careNote.isNotEmpty || careRows.any((row) => row.$2.isNotEmpty);
    return AppPage(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.lg,
        children: [
          AppBackHeader(
            title: l10n.graveDetail,
            actions: [
              AppIconButton(
                icon: Icons.edit_outlined,
                label: l10n.editGrave,
                onPressed: () => showComingSoon(context),
              ),
            ],
          ),
          AppCoverCard(
            asset: grave.photo,
            children: [
              Wrap(
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: AppSpacing.sm,
                children: [
                  AppBadge(
                    label: l10n.generationBranch(
                      grave.generation,
                      grave.branch,
                    ),
                    filled: true,
                  ),
                  Text(grave.lifeSpan, style: text.bodySmall),
                ],
              ),
              Text(l10n.elder(grave.name), style: text.headlineLarge),
              Text(
                grave.address,
                style: text.bodyMedium!.copyWith(
                  color: context.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
          AppSectionCard(
            title: l10n.locationAndDirections,
            children: [
              AppInfoRows(rows: [(l10n.coordinates, grave.coordinates)]),
              if (grave.plot.isNotEmpty)
                AppNote(
                  icon: Icons.location_on_outlined,
                  text: grave.plot,
                  color: context.highlightColor,
                ),
              // TODO: mở app bản đồ.
              AppButton(
                label: l10n.directions,
                icon: Icons.directions_outlined,
                onPressed: () => showComingSoon(context),
              ),
            ],
          ),
          if (hasCareInfo)
            AppSectionCard(
              title: l10n.epitaphAndCare,
              children: [
                AppInfoRows(rows: careRows),
                if (grave.careNote.isNotEmpty)
                  Text(l10n.careNote(grave.careNote), style: text.bodyMedium),
              ],
            ),
          if (member != null)
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: AppSpacing.md,
                children: [
                  Expanded(
                    child: AppSmallButton(
                      label: l10n.treeProfile,
                      icon: Icons.person_outline,
                      onPressed: () =>
                          context.push(MemberDetailView(memberId: member.id)),
                    ),
                  ),
                  Expanded(
                    child: AppSmallButton(
                      label: l10n.shortcutMemorial,
                      icon: Icons.spa_outlined,
                      onPressed: () =>
                          context.push(MemorialView(memberId: member.id)),
                    ),
                  ),
                ],
              ),
            ),
          AppGap.vSm,
        ],
      ),
    );
  }
}
