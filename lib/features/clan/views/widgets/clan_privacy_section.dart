import 'package:flutter/widgets.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/shared/widgets/app_card.dart';
import 'package:gia_toc_so/shared/widgets/app_radio_card.dart';

/// Chọn cho phép gửi yêu cầu tham gia, hoặc riêng tư hoàn toàn.
class ClanPrivacySection extends StatelessWidget {
  const ClanPrivacySection({
    super.key,
    required this.allowRequests,
    required this.onChanged,
  });

  final bool allowRequests;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.md,
        children: [
          Text(l10n.privacy, style: context.textTheme.labelLarge),
          AppRadioCard(
            title: l10n.privacyRequest,
            body: l10n.privacyRequestBody,
            selected: allowRequests,
            onPressed: () => onChanged(true),
          ),
          AppRadioCard(
            title: l10n.privacyPrivate,
            body: l10n.privacyPrivateBody,
            selected: !allowRequests,
            onPressed: () => onChanged(false),
          ),
        ],
      ),
    );
  }
}
