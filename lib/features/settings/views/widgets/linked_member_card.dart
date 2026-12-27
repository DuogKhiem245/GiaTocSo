import 'package:flutter/widgets.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/shared/widgets/app_card.dart';
import 'package:gia_toc_so/shared/widgets/app_dialogs.dart';
import 'package:gia_toc_so/shared/widgets/app_icon_box.dart';
import 'package:gia_toc_so/shared/widgets/app_pressable.dart';
import 'package:material_ui/material_ui.dart' show Icons;

/// Thành viên trong gia phả đã liên kết với tài khoản.
class LinkedMemberCard extends StatelessWidget {
  const LinkedMemberCard({super.key, required this.member});

  final String member;

  @override
  Widget build(BuildContext context) {
    final text = context.textTheme;
    return AppPressable(
      onPressed: () => showComingSoon(context),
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
                  Text(member, style: text.labelLarge),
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
