import 'package:flutter/widgets.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_radius.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/shared/widgets/app_badge.dart';
import 'package:gia_toc_so/shared/widgets/app_icon_box.dart';
import 'package:gia_toc_so/shared/widgets/avatar_widget.dart';
import 'package:material_ui/material_ui.dart' show Icons;

import '../../models/clan_account.dart';

/// Ảnh, tên, dòng phụ và nhãn của một tài khoản.
class AccountHeader extends StatelessWidget {
  const AccountHeader({
    super.key,
    required this.account,
    required this.subtitle,
    required this.badge,
    this.badgeFilled = false,
  });

  final ClanAccount account;
  final String subtitle;
  final String badge;
  final bool badgeFilled;

  @override
  Widget build(BuildContext context) {
    final text = context.textTheme;
    return Row(
      spacing: AppSpacing.md,
      children: [
        if (account.photo == null)
          const AppIconBox(icon: Icons.person_outline, size: 48)
        else
          AvatarWidget(
            asset: account.photo!,
            size: 48,
            borderRadius: AppRadius.fullAll,
          ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(account.name, style: text.labelLarge),
              Text(subtitle, style: text.bodySmall),
            ],
          ),
        ),
        AppBadge(label: badge, filled: badgeFilled),
      ],
    );
  }
}
