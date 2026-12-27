// Screen 24 – Lịch sử gia tộc.

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gia_toc_so/core/constants/assets_path.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/features/album/viewmodels/albums_view_model.dart';
import 'package:gia_toc_so/features/album/views/widgets/document_card.dart';
import 'package:gia_toc_so/features/clan/models/clan.dart';
import 'package:gia_toc_so/features/clan/viewmodels/clans_view_model.dart';
import 'package:gia_toc_so/shared/widgets/app_back_header.dart';
import 'package:gia_toc_so/shared/widgets/app_card.dart';
import 'package:gia_toc_so/shared/widgets/app_icon_button.dart';
import 'package:gia_toc_so/shared/widgets/app_info_rows.dart';
import 'package:gia_toc_so/shared/widgets/app_page.dart';
import 'package:gia_toc_so/shared/widgets/app_section_card.dart';
import 'package:gia_toc_so/shared/widgets/app_sheets.dart';
import 'package:gia_toc_so/shared/widgets/avatar_widget.dart';
import 'package:material_ui/material_ui.dart' show Icons;

import '../viewmodels/heritage_view_model.dart';
import 'widgets/milestone_form.dart';
import 'widgets/milestone_timeline.dart';

class HistoryView extends ConsumerWidget {
  const HistoryView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final text = context.textTheme;
    final clan = ref.watch(activeClanProvider);
    final history = ref.watch(clanHistoryProvider);
    final milestones = ref.watch(milestonesViewModelProvider);
    final documents = history == null
        ? const []
        : [
            for (final heirloom in ref.watch(albumsViewModelProvider).heirlooms)
              if (heirloom.albumId == 'gia-pha') heirloom,
          ];
    return AppPage(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.lg,
        children: [
          AppBackHeader(
            title: l10n.shortcutHistory,
            actions: [
              AppIconButton(
                icon: Icons.edit_note,
                label: l10n.addMilestone,
                onPressed: () => showAppSheet<void>(
                  context,
                  title: l10n.addMilestone,
                  child: const MilestoneForm(),
                ),
              ),
            ],
          ),
          if (clan != null) _HistoryHero(clan: clan),
          if (history != null)
            AppSectionCard(
              title: l10n.clanOrigins,
              children: [
                AppInfoRows(
                  rows: [
                    (l10n.founder, history.founder),
                    (
                      l10n.foundedIn,
                      l10n.foundedValue(
                        '${history.foundedYear}',
                        clan?.generations ?? 1,
                      ),
                    ),
                  ],
                ),
                Text(history.origin, style: text.bodyMedium),
              ],
            ),
          AppSectionCard(
            title: l10n.historicMilestones,
            children: [
              if (milestones.isEmpty)
                Text(l10n.noMilestones, style: text.bodySmall)
              else
                MilestoneTimeline(milestones: milestones),
            ],
          ),
          if (history != null)
            AppSectionCard(
              title: l10n.familyPrecepts,
              spacing: AppSpacing.sm,
              children: [
                Text(
                  '“${history.precept}”',
                  style: text.bodyMedium!.copyWith(
                    color: context.highlightColor,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ],
            ),
          if (documents.isNotEmpty)
            AppSectionCard(
              title: l10n.historicDocuments,
              spacing: AppSpacing.md,
              children: [
                for (final document in documents)
                  DocumentCard(document: document),
              ],
            ),
          AppGap.vSm,
        ],
      ),
    );
  }
}

/// Gia huy, tên và quê quán của gia tộc.
class _HistoryHero extends StatelessWidget {
  const _HistoryHero({required this.clan});

  final Clan clan;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final text = context.textTheme;
    return AppCard(
      padding: AppSpacing.xl,
      child: Row(
        spacing: AppSpacing.lg,
        children: [
          const AvatarWidget(asset: AppAssets.clanCrest, size: 64),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l10n.clanChronicle, style: text.bodySmall),
                Text(clan.name, style: text.headlineLarge),
                Text(
                  l10n.hometownValue(clan.hometown),
                  style: text.bodyMedium!.copyWith(
                    color: context.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
