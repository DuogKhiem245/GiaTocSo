// Screen 11 – Trang chủ.

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/features/album/viewmodels/albums_view_model.dart';
import 'package:gia_toc_so/features/album/views/album_detail_view.dart';
import 'package:gia_toc_so/features/clan/viewmodels/clans_view_model.dart';
import 'package:gia_toc_so/features/event/models/family_event.dart';
import 'package:gia_toc_so/features/event/viewmodels/events_view_model.dart';
import 'package:gia_toc_so/shared/widgets/app_image_card.dart';
import 'package:gia_toc_so/shared/widgets/app_tab_page.dart';
import 'package:gia_toc_so/shared/widgets/section_header.dart';

import 'widgets/clan_overview_card.dart';
import 'widgets/clan_switch_pill.dart';
import 'widgets/home_event_row.dart';
import 'widgets/home_header.dart';
import 'widgets/next_anniversary_card.dart';
import 'widgets/quick_access_grid.dart';

class HomeView extends ConsumerWidget {
  const HomeView({super.key, required this.onSelectTab});

  /// Chuyển sang tab khác: 1 Gia phả, 2 Lịch, 3 Kỷ vật.
  final ValueChanged<int> onSelectTab;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final (:clans, :activeId) = ref.watch(clansViewModelProvider);
    final clan = clans.where((clan) => clan.id == activeId).firstOrNull;
    final events = ref.watch(upcomingEventsProvider);
    final anniversary = events
        .where((event) => event.type == EventType.anniversary)
        .firstOrNull;
    final others = events.where((event) => event != anniversary).take(3);
    final heirlooms = ref.watch(albumsViewModelProvider).heirlooms;
    return AppTabPage(
      children: [
        const HomeHeader(),
        if (clan != null) ...[
          Align(
            alignment: Alignment.centerLeft,
            child: ClanSwitchPill(clan: clan),
          ),
          ClanOverviewCard(clan: clan),
        ],
        if (anniversary != null)
          _Section(
            title: l10n.nextAnniversary,
            action: l10n.viewCalendar,
            onAction: () => onSelectTab(2),
            child: NextAnniversaryCard(event: anniversary),
          ),
        _Section(
          title: l10n.quickAccess,
          child: QuickAccessGrid(onOpenTree: () => onSelectTab(1)),
        ),
        if (others.isNotEmpty)
          _Section(
            title: l10n.upcomingEvents,
            action: l10n.all,
            onAction: () => onSelectTab(2),
            child: Column(
              spacing: AppSpacing.sm,
              children: [
                for (final event in others) HomeEventRow(event: event),
              ],
            ),
          ),
        if (heirlooms.isNotEmpty)
          _Section(
            title: l10n.recentHeirlooms,
            action: l10n.heirloomStore,
            onAction: () => onSelectTab(3),
            child: AppTwoColumns(
              children: [
                for (final heirloom in heirlooms.take(2))
                  AppImageCard(
                    asset: heirloom.image,
                    title: heirloom.title,
                    subtitle: heirloom.author,
                    duration: heirloom.duration,
                    onPressed: () => context.push(
                      AlbumDetailView(albumId: heirloom.albumId),
                    ),
                  ),
              ],
            ),
          ),
      ],
    );
  }
}

/// Một mục của trang chủ: tiêu đề và nội dung.
class _Section extends StatelessWidget {
  const _Section({
    required this.title,
    required this.child,
    this.action,
    this.onAction,
  });

  final String title;
  final String? action;
  final VoidCallback? onAction;
  final Widget child;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: AppSpacing.sm),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.sm,
      children: [
        SectionHeader(title: title, action: action, onAction: onAction),
        child,
      ],
    ),
  );
}
