import 'package:flutter/widgets.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_colors.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/shared/widgets/app_card.dart';
import 'package:gia_toc_so/shared/widgets/app_dialogs.dart';
import 'package:gia_toc_so/shared/widgets/app_text_button.dart';
import 'package:material_ui/material_ui.dart' show Icons;

import '../../models/member.dart';
import 'member_avatar.dart';
import 'member_labels.dart';

/// Ảnh đại diện: gợi ý tải ảnh khi thêm mới, ảnh và tên khi chỉnh sửa.
class MemberPhotoCard extends StatelessWidget {
  const MemberPhotoCard({super.key, required this.member});

  final Member? member;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final text = context.textTheme;
    return AppCard(
      child: Row(
        spacing: AppSpacing.lg,
        children: [
          if (member != null)
            MemberAvatar(member: member!, size: 72)
          else
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                color: context.colorScheme.primaryContainer,
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.accent),
              ),
              child: Icon(
                Icons.add_a_photo_outlined,
                size: 28,
                color: context.highlightColor,
              ),
            ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(member?.name ?? l10n.portrait, style: text.labelLarge),
                Text(
                  member?.place(l10n) ?? l10n.portraitHint,
                  style: text.bodySmall,
                ),
                // TODO: chọn ảnh từ máy.
                AppTextButton(
                  label: member == null
                      ? l10n.uploadFromDevice
                      : l10n.changePortrait,
                  color: context.highlightColor,
                  onPressed: () => showComingSoon(context),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
