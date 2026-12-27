import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_border.dart';
import 'package:gia_toc_so/core/theme/app_colors.dart';
import 'package:gia_toc_so/core/theme/app_radius.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/features/clan/viewmodels/clans_view_model.dart';
import 'package:gia_toc_so/features/member/models/member.dart';
import 'package:gia_toc_so/features/member/viewmodels/members_view_model.dart';
import 'package:gia_toc_so/features/member/views/widgets/member_avatar.dart';
import 'package:gia_toc_so/features/member/views/widgets/member_labels.dart';

import '../../models/export_options.dart';
import '../../viewmodels/family_tree_view_model.dart';

/// Hình thu nhỏ của bản in: hai đời đầu và các chi, đổi theo lựa chọn.
class ExportPreview extends ConsumerWidget {
  const ExportPreview({
    super.key,
    required this.options,
    this.fullPage = false,
  });

  final ExportOptions options;

  /// Hiện cả trang giấy theo đúng tỉ lệ.
  final bool fullPage;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final text = context.textTheme;
    final clan = ref.watch(activeClanProvider);
    final members = ref.watch(membersViewModelProvider);
    final root = rootCandidates(members).firstOrNull;
    final children = root == null
        ? const <Member>[]
        : [
            for (final child in members.childrenOf(root))
              if (options.branch == 0 || child.branch == options.branch) child,
          ];
    final branches = options.branch == 0
        ? [for (var i = 1; i <= (clan?.branches ?? 1); i++) i]
        : [options.branch];

    final content = Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          l10n.exportHeading((clan?.name ?? '').toUpperCase()),
          textAlign: TextAlign.center,
          style: text.labelMedium!.copyWith(color: context.highlightColor),
        ),
        AppGap.vSm,
        if (root == null)
          Text(l10n.emptyTreeTitle, style: text.bodySmall)
        else ...[
          _PersonBox(member: root, options: options),
          if (children.isNotEmpty) ...[
            Container(width: 2, height: 12, color: AppColors.accent),
            Wrap(
              alignment: WrapAlignment.center,
              spacing: AppSpacing.sm,
              runSpacing: AppSpacing.sm,
              children: [
                for (final child in children)
                  _PersonBox(member: child, options: options),
              ],
            ),
          ],
        ],
        AppGap.vMd,
        Text(
          branches.map(l10n.branchValue).join('  ·  '),
          textAlign: TextAlign.center,
          style: text.bodySmall,
        ),
      ],
    );

    final page = Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: context.theme.scaffoldBackgroundColor,
        borderRadius: AppRadius.mdAll,
        border: Border.all(
          color: options.traditional
              ? AppColors.accent
              : context.colorScheme.outline,
          width: options.traditional
              ? AppBorderWidth.strong
              : AppBorderWidth.thin,
        ),
      ),
      // Trang giấy có cỡ cố định nên nội dung tự thu nhỏ cho vừa.
      child: fullPage
          ? FittedBox(
              fit: BoxFit.scaleDown,
              child: SizedBox(width: 300, child: content),
            )
          : content,
    );
    if (!fullPage) return page;
    // Khổ A có tỉ lệ cạnh là căn hai.
    return AspectRatio(
      aspectRatio: options.landscape ? 1.414 : 1 / 1.414,
      child: page,
    );
  }
}

class _PersonBox extends StatelessWidget {
  const _PersonBox({required this.member, required this.options});

  final Member member;
  final ExportOptions options;

  @override
  Widget build(BuildContext context) {
    final text = context.textTheme;
    final showYears =
        options.showYears && (member.deceased || !options.hidePrivate);
    return Container(
      padding: const EdgeInsets.all(AppSpacing.sm),
      decoration: BoxDecoration(
        color: context.colorScheme.surface,
        borderRadius: AppRadius.smAll,
        border: Border.all(color: context.colorScheme.outline),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: AppSpacing.sm,
        children: [
          if (options.showPhotos)
            MemberAvatar(member: member, size: 28, showDeceased: false),
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(member.name, style: text.labelMedium),
                if (showYears)
                  Text(member.lifeSpan(context.l10n), style: text.bodySmall),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
