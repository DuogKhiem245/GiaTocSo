import 'package:flutter/widgets.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/shared/widgets/app_badge.dart';
import 'package:gia_toc_so/shared/widgets/app_cover_card.dart';
import 'package:gia_toc_so/shared/widgets/app_small_button.dart';

import '../../models/grave.dart';
import '../grave_detail_view.dart';

/// Một mộ phần trong danh sách.
class GraveCard extends StatelessWidget {
  const GraveCard({super.key, required this.grave});

  final Grave grave;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final text = context.textTheme;
    return AppCoverCard(
      asset: grave.photo,
      imageHeight: 140,
      children: [
        Row(
          spacing: AppSpacing.sm,
          children: [
            Expanded(
              child: Text(l10n.elder(grave.name), style: text.titleMedium),
            ),
            AppBadge(
              label: l10n.generationOrdinal(grave.generation),
              filled: true,
            ),
          ],
        ),
        Text('${grave.lifeSpan} · ${grave.place}', style: text.bodySmall),
        AppSmallButton(
          label: l10n.viewDetail,
          onPressed: () => context.push(GraveDetailView(grave: grave)),
        ),
      ],
    );
  }
}
