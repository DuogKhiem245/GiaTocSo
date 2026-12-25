// Screen 10 – Chọn gia tộc.

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/features/main_navigation/views/main_tabs_view.dart';
import 'package:gia_toc_so/shared/widgets/app_button.dart';
import 'package:gia_toc_so/shared/widgets/app_page.dart';
import 'package:material_ui/material_ui.dart' show Icons;

import '../viewmodels/clans_view_model.dart';
import 'create_clan_view.dart';
import 'join_clan_view.dart';
import 'widgets/clan_card.dart';
import 'widgets/clan_empty_card.dart';
import 'widgets/clan_select_header.dart';

class ClanSelectView extends ConsumerWidget {
  const ClanSelectView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final (:clans, :activeId) = ref.watch(clansViewModelProvider);
    return AppPage(
      footer: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.md,
        children: [
          AppButton(
            label: l10n.createNewClan,
            icon: Icons.add_circle_outline,
            onPressed: () => context.push(const CreateClanView()),
          ),
          AppButton(
            label: l10n.joinClan,
            icon: Icons.group_add_outlined,
            outlined: true,
            onPressed: () => context.push(const JoinClanView()),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.md,
        children: [
          const Padding(
            padding: EdgeInsets.only(top: AppSpacing.xl),
            child: ClanSelectHeader(),
          ),
          if (clans.isEmpty)
            const ClanEmptyCard()
          else
            Text(
              l10n.joinedClans(clans.length),
              style: context.textTheme.labelLarge,
            ),
          for (final clan in clans)
            ClanCard(
              clan: clan,
              active: clan.id == activeId,
              onPressed: () {
                ref.read(clansViewModelProvider.notifier).select(clan);
                context.pushAndClear(const MainTabsView());
              },
            ),
        ],
      ),
    );
  }
}
