import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/features/clan/viewmodels/clans_view_model.dart';
import 'package:gia_toc_so/shared/widgets/app_button.dart';
import 'package:gia_toc_so/shared/widgets/app_cover_card.dart';
import 'package:gia_toc_so/shared/widgets/app_dialogs.dart';
import 'package:material_ui/material_ui.dart' show Icons;

import '../../models/ancestral_hall.dart';

/// Ảnh, tên, địa chỉ và nút chỉ đường đến nhà thờ.
class HallCoverCard extends ConsumerWidget {
  const HallCoverCard({super.key, required this.hall});

  final AncestralHall hall;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final text = context.textTheme;
    final clan = ref.watch(activeClanProvider)?.name ?? '';
    return AppCoverCard(
      asset: hall.photo,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.clanHall(clan.toUpperCase()), style: text.bodySmall),
            Text(hall.name, style: text.headlineLarge),
          ],
        ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: AppSpacing.sm,
          children: [
            Icon(
              Icons.location_on_outlined,
              size: 20,
              color: context.highlightColor,
            ),
            Expanded(child: Text(hall.address, style: text.bodyMedium)),
          ],
        ),
        // TODO: mở app bản đồ.
        AppButton(
          label: l10n.hallDirections,
          icon: Icons.directions_outlined,
          onPressed: () => showComingSoon(context),
        ),
      ],
    );
  }
}
