import 'package:flutter/widgets.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_radius.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/features/clan/models/clan.dart';
import 'package:gia_toc_so/shared/widgets/app_badge.dart';
import 'package:gia_toc_so/shared/widgets/app_card.dart';
import 'package:gia_toc_so/shared/widgets/app_sheets.dart';
import 'package:gia_toc_so/shared/widgets/app_small_button.dart';
import 'package:gia_toc_so/shared/widgets/avatar_widget.dart';
import 'package:material_ui/material_ui.dart' show Icons;

import '../../models/profile.dart';
import 'edit_profile_form.dart';

/// Ảnh, tên, email, vai trò và nút chỉnh sửa hồ sơ.
class ProfileCard extends StatelessWidget {
  const ProfileCard({super.key, required this.profile, required this.clan});

  final Profile profile;
  final Clan? clan;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final text = context.textTheme;
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.lg,
        children: [
          Row(
            spacing: AppSpacing.lg,
            children: [
              AvatarWidget(
                asset: profile.avatar,
                size: 64,
                borderRadius: AppRadius.fullAll,
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(profile.name, style: text.titleLarge),
                    Text(profile.email, style: text.bodySmall),
                    if (clan != null) ...[
                      AppGap.vSm,
                      AppBadge(
                        label:
                            '${clan!.isAdmin ? l10n.roleAdmin : l10n.roleMember}'
                            ' · ${clan!.name}',
                        filled: true,
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
          AppSmallButton(
            label: l10n.editProfile,
            icon: Icons.edit_outlined,
            onPressed: () => showAppSheet<void>(
              context,
              title: l10n.editProfile,
              child: EditProfileForm(profile: profile),
            ),
          ),
        ],
      ),
    );
  }
}
