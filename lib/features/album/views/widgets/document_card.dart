import 'package:flutter/widgets.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/shared/widgets/app_card.dart';
import 'package:gia_toc_so/shared/widgets/app_dialogs.dart';
import 'package:gia_toc_so/shared/widgets/app_icon_box.dart';
import 'package:gia_toc_so/shared/widgets/app_pressable.dart';
import 'package:material_ui/material_ui.dart' show Icons;

import '../../models/heirloom.dart';
import 'heirloom_labels.dart';

/// Một tài liệu hoặc câu chuyện trong album.
class DocumentCard extends StatelessWidget {
  const DocumentCard({super.key, required this.document});

  final Heirloom document;

  @override
  Widget build(BuildContext context) {
    final text = context.textTheme;
    return AppPressable(
      onPressed: () => showComingSoon(context),
      child: AppCard(
        child: Row(
          spacing: AppSpacing.md,
          children: [
            AppIconBox(icon: document.type.icon),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(document.title, style: text.labelLarge),
                  Text(
                    [?document.fileInfo, document.author].join(' · '),
                    style: text.bodySmall,
                  ),
                ],
              ),
            ),
            if (document.fileInfo != null)
              Icon(
                Icons.download_outlined,
                size: 22,
                color: context.colorScheme.onSurfaceVariant,
                semanticLabel: context.l10n.download,
              ),
          ],
        ),
      ),
    );
  }
}
