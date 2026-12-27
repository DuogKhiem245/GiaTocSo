import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/features/member/viewmodels/members_view_model.dart';
import 'package:gia_toc_so/features/member/views/member_detail_view.dart';
import 'package:gia_toc_so/features/member/views/widgets/member_labels.dart';
import 'package:gia_toc_so/shared/widgets/app_card.dart';
import 'package:gia_toc_so/shared/widgets/app_icon_box.dart';
import 'package:gia_toc_so/shared/widgets/app_pressable.dart';
import 'package:material_ui/material_ui.dart' show Icons;

/// Thành viên trong gia phả đã liên kết với tài khoản.
class LinkedMemberCard extends ConsumerWidget {
  const LinkedMemberCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final member = ref.watch(currentMemberProvider);
    // Gia tộc đang mở chưa có hồ sơ của người dùng.
    if (member == null) return const SizedBox.shrink();
    final text = context.textTheme;
    return AppPressable(
      onPressed: () => context.push(MemberDetailView(memberId: member.id)),
      child: AppCard(
        child: Row(
          spacing: AppSpacing.md,
          children: [
            const AppIconBox(icon: Icons.account_tree_outlined),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(context.l10n.linkedMember, style: text.bodySmall),
                  Text(
                    '${member.name} · ${member.place(context.l10n)}',
                    style: text.labelLarge,
                  ),
                ],
              ),
            ),
            Icon(
              Icons.chevron_right,
              size: 20,
              color: context.colorScheme.onSurfaceVariant,
            ),
          ],
        ),
      ),
    );
  }
}
