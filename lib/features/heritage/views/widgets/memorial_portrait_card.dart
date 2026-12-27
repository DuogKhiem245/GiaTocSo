import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_border.dart';
import 'package:gia_toc_so/core/theme/app_colors.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/features/event/viewmodels/events_view_model.dart';
import 'package:gia_toc_so/features/event/views/widgets/event_labels.dart';
import 'package:gia_toc_so/features/member/models/member.dart';
import 'package:gia_toc_so/features/member/views/widgets/member_avatar.dart';
import 'package:gia_toc_so/features/member/views/widgets/member_labels.dart';
import 'package:gia_toc_so/shared/widgets/app_card.dart';
import 'package:gia_toc_so/shared/widgets/app_note.dart';
import 'package:material_ui/material_ui.dart' show Icons;

/// Di ảnh, tên, năm sinh – năm mất và ngày giỗ sắp tới.
class MemorialPortraitCard extends ConsumerWidget {
  const MemorialPortraitCard({super.key, required this.member});

  final Member member;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final text = context.textTheme;
    final anniversary = ref.watch(anniversaryProvider(member.name));
    return AppCard(
      padding: AppSpacing.xl,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(AppSpacing.xs),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: AppColors.accent,
                width: AppBorderWidth.strong,
              ),
            ),
            child: MemberAvatar(member: member, size: 120, showDeceased: false),
          ),
          AppGap.vMd,
          Text(
            l10n.elder(member.name),
            textAlign: TextAlign.center,
            style: text.headlineLarge,
          ),
          Text(member.lifeSpan(l10n), style: text.bodySmall),
          Container(
            width: 32,
            height: 1,
            margin: const EdgeInsets.symmetric(vertical: AppSpacing.md),
            color: AppColors.accent,
          ),
          Text(
            '“${l10n.foreverInMemory}”',
            textAlign: TextAlign.center,
            style: text.titleMedium!.copyWith(
              color: context.highlightColor,
              fontStyle: FontStyle.italic,
            ),
          ),
          if (anniversary != null) ...[
            AppGap.vMd,
            AppNote(
              icon: Icons.event_outlined,
              text: l10n.nextAnniversaryNote(
                anniversary.lunarText(l10n),
                anniversary.daysLeftText(l10n),
              ),
              color: context.highlightColor,
            ),
          ],
        ],
      ),
    );
  }
}
