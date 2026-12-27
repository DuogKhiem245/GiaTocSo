// Screen 33 – Xuất gia phả.

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/features/clan/viewmodels/clans_view_model.dart';
import 'package:gia_toc_so/shared/widgets/app_back_header.dart';
import 'package:gia_toc_so/shared/widgets/app_button.dart';
import 'package:gia_toc_so/shared/widgets/app_card.dart';
import 'package:gia_toc_so/shared/widgets/app_dialogs.dart';
import 'package:gia_toc_so/shared/widgets/app_note.dart';
import 'package:gia_toc_so/shared/widgets/app_page.dart';
import 'package:gia_toc_so/shared/widgets/app_sheets.dart';
import 'package:gia_toc_so/shared/widgets/app_small_button.dart';
import 'package:material_ui/material_ui.dart' show Icons;

import '../models/export_options.dart';
import 'widgets/export_options_card.dart';
import 'widgets/export_preview.dart';

class ExportTreeView extends ConsumerStatefulWidget {
  const ExportTreeView({super.key});

  @override
  ConsumerState<ExportTreeView> createState() => _ExportTreeViewState();
}

class _ExportTreeViewState extends ConsumerState<ExportTreeView> {
  ExportOptions _options = const ExportOptions();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final text = context.textTheme;
    final clan = ref.watch(activeClanProvider);
    final fileName = l10n.exportFileName(
      clan?.name ?? '',
      '${DateTime.now().year}',
    );
    return AppPage(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.lg,
        children: [
          AppBackHeader(title: l10n.exportTree),
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: AppSpacing.md,
              children: [
                Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  spacing: AppSpacing.sm,
                  children: [
                    Text(l10n.layoutPreview, style: text.labelMedium),
                    Text(
                      [
                        _options.paper.name.toUpperCase(),
                        _options.landscape
                            ? l10n.paperLandscape
                            : l10n.paperPortrait,
                        _options.traditional
                            ? l10n.styleTraditional
                            : l10n.styleMinimal,
                      ].join(' · '),
                      style: text.bodySmall,
                    ),
                  ],
                ),
                ExportPreview(options: _options),
              ],
            ),
          ),
          ExportOptionsCard(
            options: _options,
            clan: clan,
            onChanged: (options) => setState(() => _options = options),
          ),
          AppNote(
            icon: Icons.description_outlined,
            text: '$fileName.${_options.format.name}',
          ),
          AppSmallButton(
            label: l10n.preview,
            icon: Icons.visibility_outlined,
            onPressed: () => showAppSheet<void>(
              context,
              title: l10n.preview,
              child: ExportPreview(options: _options, fullPage: true),
            ),
          ),
          // TODO: tạo tệp và cho lưu hoặc chia sẻ.
          AppButton(
            label: l10n.exportTree,
            icon: Icons.download_outlined,
            onPressed: () => showComingSoon(context),
          ),
          AppGap.vSm,
        ],
      ),
    );
  }
}
