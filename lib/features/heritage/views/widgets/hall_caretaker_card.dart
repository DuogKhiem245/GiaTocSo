import 'package:flutter/widgets.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_radius.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/shared/widgets/app_icon_box.dart';
import 'package:gia_toc_so/shared/widgets/app_section_card.dart';
import 'package:gia_toc_so/shared/widgets/avatar_widget.dart';
import 'package:material_ui/material_ui.dart' show Icons;

import '../../models/ancestral_hall.dart';

/// Lịch sử xây dựng và người trông nom nhà thờ.
class HallCaretakerCard extends StatelessWidget {
  const HallCaretakerCard({super.key, required this.hall});

  final AncestralHall hall;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final text = context.textTheme;
    return AppSectionCard(
      title: l10n.hallHistory,
      spacing: AppSpacing.md,
      children: [
        Text(hall.history, style: text.bodyMedium),
        Container(height: 1, color: context.colorScheme.outline),
        Row(
          spacing: AppSpacing.md,
          children: [
            if (hall.caretakerPhoto == null)
              const AppIconBox(icon: Icons.person_outline)
            else
              AvatarWidget(
                asset: hall.caretakerPhoto!,
                size: 44,
                borderRadius: AppRadius.fullAll,
              ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l10n.caretaker, style: text.bodySmall),
                  Text(hall.caretaker, style: text.labelLarge),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}
