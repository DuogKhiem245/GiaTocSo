import 'package:flutter/widgets.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/shared/widgets/app_card.dart';
import 'package:material_ui/material_ui.dart' show Icons;

/// Hiện khi người dùng chưa tham gia gia tộc nào.
class ClanEmptyCard extends StatelessWidget {
  const ClanEmptyCard({super.key});

  @override
  Widget build(BuildContext context) => AppCard(
    padding: AppSpacing.xl,
    child: Column(
      spacing: AppSpacing.sm,
      children: [
        Icon(
          Icons.account_tree_outlined,
          size: 32,
          color: context.colorScheme.secondary,
        ),
        Text(
          context.l10n.noClanTitle,
          textAlign: TextAlign.center,
          style: context.textTheme.labelLarge,
        ),
        Text(
          context.l10n.noClanBody,
          textAlign: TextAlign.center,
          style: context.textTheme.bodyMedium!.copyWith(
            color: context.colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    ),
  );
}
