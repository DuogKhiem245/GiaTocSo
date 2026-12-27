import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_border.dart';
import 'package:gia_toc_so/core/theme/app_radius.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/features/member/models/member.dart';
import 'package:gia_toc_so/features/member/viewmodels/members_view_model.dart';
import 'package:gia_toc_so/features/member/views/member_detail_view.dart';
import 'package:gia_toc_so/features/member/views/widgets/member_avatar.dart';
import 'package:gia_toc_so/features/member/views/widgets/member_labels.dart';
import 'package:gia_toc_so/shared/widgets/app_pressable.dart';

/// Ô của một thành viên trên cây, chạm vào để mở hồ sơ.
class TreeNodeCard extends ConsumerWidget {
  const TreeNodeCard({
    super.key,
    required this.member,
    required this.selected,
    this.isSpouse = false,
  });

  final Member member;
  final bool selected;

  /// Vợ hoặc chồng của người làm gốc.
  final bool isSpouse;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final text = context.textTheme;
    final colors = context.colorScheme;
    final isYou = ref.watch(currentMemberProvider)?.id == member.id;
    final label = isYou
        ? l10n.youLabel(member.generation)
        : !isSpouse
        ? member.place(l10n)
        : member.gender == Gender.female
        ? l10n.wifeLabel(member.generation)
        : l10n.husbandLabel(member.generation);
    return AppPressable(
      onPressed: () => context.push(MemberDetailView(memberId: member.id)),
      child: Container(
        width: 140,
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.sm,
          vertical: AppSpacing.md,
        ),
        decoration: BoxDecoration(
          color: selected ? colors.primaryContainer : colors.surface,
          borderRadius: AppRadius.lgAll,
        ),
        // Vẽ viền đè lên trên để ô đang chọn không to hơn ô khác.
        foregroundDecoration: BoxDecoration(
          borderRadius: AppRadius.lgAll,
          border: Border.all(
            color: selected ? context.highlightColor : colors.outline,
            width: selected ? AppBorderWidth.strong : AppBorderWidth.thin,
          ),
        ),
        child: Column(
          spacing: AppSpacing.xs,
          children: [
            MemberAvatar(member: member),
            Text(
              label,
              textAlign: TextAlign.center,
              style: text.bodySmall!.copyWith(
                color: selected ? colors.onSurface : null,
              ),
            ),
            Text(
              member.name,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: text.labelMedium,
            ),
            Text(member.lifeSpan(l10n), style: text.bodySmall),
          ],
        ),
      ),
    );
  }
}
