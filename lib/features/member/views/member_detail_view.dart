// Screen 14 – Chi tiết thành viên.

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/features/album/viewmodels/albums_view_model.dart';
import 'package:gia_toc_so/features/album/views/widgets/heirloom_photo_row.dart';
import 'package:gia_toc_so/shared/widgets/app_back_header.dart';
import 'package:gia_toc_so/shared/widgets/app_icon_button.dart';
import 'package:gia_toc_so/shared/widgets/app_page.dart';
import 'package:gia_toc_so/shared/widgets/app_section_card.dart';
import 'package:material_ui/material_ui.dart' show Icons;

import '../models/member.dart';
import '../viewmodels/members_view_model.dart';
import 'member_form_view.dart';
import 'widgets/member_hero_card.dart';
import 'widgets/member_info_card.dart';
import 'widgets/member_relations_card.dart';

class MemberDetailView extends ConsumerWidget {
  const MemberDetailView({super.key, required this.memberId});

  final String memberId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final member = ref.watch(membersViewModelProvider).byId(memberId);
    // Vừa bị xóa, trang này sắp đóng.
    if (member == null) return const AppPage(child: SizedBox());
    // TODO: chỉ lấy kỷ vật có gắn thẻ thành viên này.
    final photos = ref
        .watch(albumsViewModelProvider)
        .heirlooms
        .take(2)
        .toList();
    return AppPage(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.lg,
        children: [
          AppBackHeader(
            title: l10n.memberProfile,
            actions: [
              AppIconButton(
                icon: Icons.edit_outlined,
                label: l10n.editMember,
                onPressed: () => context.push(MemberFormView(member: member)),
              ),
            ],
          ),
          MemberHeroCard(member: member),
          MemberInfoCard(member: member),
          if (member.bio.isNotEmpty)
            AppSectionCard(
              title: l10n.biography,
              spacing: AppSpacing.sm,
              children: [Text(member.bio, style: context.textTheme.bodyMedium)],
            ),
          MemberRelationsCard(member: member),
          if (photos.isNotEmpty)
            AppSectionCard(
              title: l10n.relatedPhotos,
              spacing: AppSpacing.md,
              children: [HeirloomPhotoRow(photos: photos)],
            ),
          AppGap.vSm,
        ],
      ),
    );
  }
}
