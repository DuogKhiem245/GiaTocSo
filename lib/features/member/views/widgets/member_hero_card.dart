import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/features/family_tree/views/family_tree_view.dart';
import 'package:gia_toc_so/shared/widgets/app_badge.dart';
import 'package:gia_toc_so/shared/widgets/app_card.dart';
import 'package:gia_toc_so/shared/widgets/app_small_button.dart';
import 'package:material_ui/material_ui.dart' show Icons;

import '../../models/member.dart';
import '../kinship_view.dart';
import 'member_avatar.dart';
import 'member_labels.dart';

/// Ảnh, tên, đời, chi và hai nút xem trên cây, tra vai vế.
class MemberHeroCard extends ConsumerWidget {
  const MemberHeroCard({super.key, required this.member});

  final Member member;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final text = context.textTheme;
    return AppCard(
      child: Column(
        spacing: AppSpacing.md,
        children: [
          MemberAvatar(member: member, size: 96),
          Column(
            children: [
              Text(
                member.name,
                textAlign: TextAlign.center,
                style: text.headlineLarge,
              ),
              if (member.nickname.isNotEmpty)
                Text(
                  l10n.knownAs(member.nickname),
                  textAlign: TextAlign.center,
                  style: text.bodySmall,
                ),
            ],
          ),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            children: [
              AppBadge(label: member.place(l10n), filled: true),
              AppBadge(label: member.deceased ? l10n.deceased : l10n.living),
            ],
          ),
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: AppSpacing.md,
              children: [
                Expanded(
                  child: AppSmallButton(
                    label: l10n.viewOnTree,
                    icon: Icons.account_tree_outlined,
                    filled: true,
                    onPressed: () => showOnFamilyTree(context, ref, member),
                  ),
                ),
                Expanded(
                  child: AppSmallButton(
                    label: l10n.shortcutKinship,
                    icon: Icons.diversity_3,
                    onPressed: () => context.push(KinshipView(memberB: member)),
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
