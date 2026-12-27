import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_radius.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/core/utils/date_utils.dart';
import 'package:gia_toc_so/features/member/models/kinship.dart';
import 'package:gia_toc_so/features/member/models/member.dart';
import 'package:gia_toc_so/features/member/viewmodels/members_view_model.dart';
import 'package:gia_toc_so/shared/widgets/app_button.dart';
import 'package:gia_toc_so/shared/widgets/app_section_card.dart';
import 'package:gia_toc_so/shared/widgets/app_sheets.dart';
import 'package:material_ui/material_ui.dart' show Icons;

import '../../models/tribute.dart';
import '../../viewmodels/heritage_view_model.dart';

/// Lời tưởng nhớ của con cháu và nút gửi lời mới.
class TributesCard extends ConsumerWidget {
  const TributesCard({super.key, required this.member});

  /// Người được tưởng nhớ.
  final Member member;

  Future<void> _write(BuildContext context, WidgetRef ref) async {
    final l10n = context.l10n;
    final text = await showTextSheet(
      context,
      title: l10n.writeTribute,
      label: l10n.tributeLabel,
      hint: l10n.tributeHint(l10n.elder(member.name)),
      buttonLabel: l10n.send,
      maxLines: 4,
    );
    if (text == null) return;
    ref
        .read(tributesViewModelProvider.notifier)
        .send(memberId: member.id, text: text);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final members = ref.watch(membersViewModelProvider);
    final tributes = [
      for (final tribute in ref.watch(tributesViewModelProvider))
        if (tribute.memberId == member.id) tribute,
    ];

    /// Người viết là gì của người đã khuất, ví dụ "Cháu nội".
    String? relationOf(Tribute tribute) {
      final author = members.byId(tribute.authorId);
      return author == null ? null : findKinship(members, member, author)?.term;
    }

    return AppSectionCard(
      title: l10n.familyTributes,
      spacing: AppSpacing.md,
      children: [
        AppButton(
          label: l10n.writeTribute,
          icon: Icons.edit_outlined,
          onPressed: () => _write(context, ref),
        ),
        if (tributes.isEmpty)
          Text(l10n.noTributes, style: context.textTheme.bodySmall),
        for (final tribute in tributes)
          _TributeBox(
            author: [tribute.author, ?relationOf(tribute)].join(' · '),
            tribute: tribute,
          ),
      ],
    );
  }
}

class _TributeBox extends StatelessWidget {
  const _TributeBox({required this.author, required this.tribute});

  final String author;
  final Tribute tribute;

  @override
  Widget build(BuildContext context) {
    final text = context.textTheme;
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: context.theme.scaffoldBackgroundColor,
        borderRadius: AppRadius.mdAll,
        border: Border.all(color: context.colorScheme.outline),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.xs,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: AppSpacing.sm,
            children: [
              Expanded(child: Text(author, style: text.labelMedium)),
              Text(tribute.date.dmy, style: text.bodySmall),
            ],
          ),
          Text(tribute.text, style: text.bodyMedium),
        ],
      ),
    );
  }
}
