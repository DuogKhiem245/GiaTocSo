// Screen 28 – Không gian tưởng niệm.

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/features/album/viewmodels/albums_view_model.dart';
import 'package:gia_toc_so/features/album/views/widgets/heirloom_photo_row.dart';
import 'package:gia_toc_so/features/member/models/member.dart';
import 'package:gia_toc_so/features/member/viewmodels/members_view_model.dart';
import 'package:gia_toc_so/features/member/views/widgets/member_picker.dart';
import 'package:gia_toc_so/shared/widgets/app_back_header.dart';
import 'package:gia_toc_so/shared/widgets/app_empty_state.dart';
import 'package:gia_toc_so/shared/widgets/app_page.dart';
import 'package:gia_toc_so/shared/widgets/app_section_card.dart';
import 'package:material_ui/material_ui.dart' show Icons;

import 'widgets/memorial_person_button.dart';
import 'widgets/memorial_portrait_card.dart';
import 'widgets/tributes_card.dart';

class MemorialView extends ConsumerStatefulWidget {
  const MemorialView({super.key, this.memberId});

  /// Người được tưởng niệm, null là người đầu tiên.
  final String? memberId;

  @override
  ConsumerState<MemorialView> createState() => _MemorialViewState();
}

class _MemorialViewState extends ConsumerState<MemorialView> {
  late String? _memberId = widget.memberId;

  Future<void> _pick(List<Member> deceased) async {
    final picked = await showMemberPicker(
      context,
      title: context.l10n.chooseMemorialPerson,
      members: deceased,
    );
    if (picked != null) setState(() => _memberId = picked.member?.id);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final deceased = [
      for (final member in ref.watch(membersViewModelProvider))
        if (member.deceased) member,
    ];
    final member = deceased.byId(_memberId) ?? deceased.firstOrNull;
    final heirlooms = ref.watch(albumsViewModelProvider).heirlooms;
    // TODO: chỉ lấy kỷ vật có gắn thẻ người này.
    final photos = [
      for (final heirloom in heirlooms)
        if (const ['nep-nha', 'ban-chep'].contains(heirloom.id)) heirloom,
    ];
    return AppPage(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.lg,
        children: [
          AppBackHeader(title: l10n.memorialSpace),
          if (member == null)
            AppEmptyState(
              icon: Icons.spa_outlined,
              title: l10n.noMemorialTitle,
              body: l10n.noMemorialBody,
            )
          else ...[
            MemorialPersonButton(
              member: member,
              onPressed: () => _pick(deceased),
            ),
            MemorialPortraitCard(member: member),
            if (member.bio.isNotEmpty)
              AppSectionCard(
                title: l10n.bioAndContributions,
                spacing: AppSpacing.sm,
                children: [
                  Text(member.bio, style: context.textTheme.bodyMedium),
                ],
              ),
            if (photos.isNotEmpty)
              AppSectionCard(
                title: l10n.memoryPhotos,
                spacing: AppSpacing.md,
                children: [HeirloomPhotoRow(photos: photos)],
              ),
            TributesCard(member: member),
          ],
          AppGap.vSm,
        ],
      ),
    );
  }
}
