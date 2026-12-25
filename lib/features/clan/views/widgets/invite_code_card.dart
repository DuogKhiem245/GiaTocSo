import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/shared/widgets/app_button.dart';
import 'package:gia_toc_so/shared/widgets/app_card.dart';
import 'package:gia_toc_so/shared/widgets/app_dialogs.dart';
import 'package:gia_toc_so/shared/widgets/app_text_field.dart';
import 'package:material_ui/material_ui.dart' show Icons;

/// Tìm gia tộc bằng mã mời, mã QR hoặc liên kết.
class InviteCodeCard extends StatelessWidget {
  const InviteCodeCard({
    super.key,
    required this.code,
    required this.notFound,
    required this.onSearch,
  });

  final TextEditingController code;
  final bool notFound;
  final VoidCallback onSearch;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.md,
        children: [
          AppTextField(
            label: l10n.inviteCode,
            placeholder: 'DUONG-TG-2026',
            controller: code,
            textCapitalization: TextCapitalization.characters,
            textInputAction: TextInputAction.search,
            onSubmitted: onSearch,
          ),
          if (notFound)
            Text(
              l10n.clanNotFound,
              style: context.textTheme.bodySmall!.copyWith(
                color: context.colorScheme.error,
              ),
            ),
          AppButton(
            label: l10n.findClan,
            icon: Icons.search,
            onPressed: onSearch,
          ),
          Row(
            spacing: AppSpacing.md,
            children: [
              Expanded(
                child: AppButton(
                  label: l10n.scanQr,
                  icon: Icons.qr_code_scanner,
                  outlined: true,
                  onPressed: () => showComingSoon(context),
                ),
              ),
              Expanded(
                child: AppButton(
                  label: l10n.openLink,
                  icon: Icons.link,
                  outlined: true,
                  onPressed: () => showComingSoon(context),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
