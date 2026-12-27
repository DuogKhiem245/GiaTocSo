import 'package:flutter/widgets.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/features/clan/models/clan.dart';
import 'package:gia_toc_so/shared/widgets/app_choices.dart';
import 'package:gia_toc_so/shared/widgets/app_card.dart';
import 'package:gia_toc_so/shared/widgets/app_list_group.dart';
import 'package:gia_toc_so/shared/widgets/app_picker_field.dart';
import 'package:material_ui/material_ui.dart' show Icons;

import '../../models/export_options.dart';

/// Định dạng, phạm vi, khổ giấy, phong cách và những gì được in.
class ExportOptionsCard extends StatelessWidget {
  const ExportOptionsCard({
    super.key,
    required this.options,
    required this.clan,
    required this.onChanged,
  });

  final ExportOptions options;
  final Clan? clan;
  final ValueChanged<ExportOptions> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.lg,
      children: [
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: AppSpacing.md,
            children: [
              _Labeled(
                label: l10n.exportFormat,
                child: AppChoices(
                  values: ExportFormat.values,
                  labelOf: (format) => format.name.toUpperCase(),
                  selected: options.format,
                  layout: ChoiceLayout.equal,
                  onSelected: (format) =>
                      onChanged(options.copyWith(format: format)),
                ),
              ),
              AppSelectField(
                label: l10n.exportScope,
                value: options.branch,
                options: [for (var i = 0; i <= (clan?.branches ?? 1); i++) i],
                labelOf: (branch) => branch == 0
                    ? l10n.audienceClan(clan?.memberCount ?? 0)
                    : l10n.branchValue(branch),
                onChanged: (branch) =>
                    onChanged(options.copyWith(branch: branch)),
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: AppSpacing.md,
                children: [
                  Expanded(
                    child: AppSelectField(
                      label: l10n.paperSize,
                      value: options.paper,
                      options: PaperSize.values,
                      labelOf: (paper) => paper.name.toUpperCase(),
                      onChanged: (paper) =>
                          onChanged(options.copyWith(paper: paper)),
                    ),
                  ),
                  Expanded(
                    child: AppSelectField(
                      label: l10n.paperOrientation,
                      value: options.landscape,
                      options: const [false, true],
                      labelOf: (landscape) =>
                          landscape ? l10n.paperLandscape : l10n.paperPortrait,
                      onChanged: (landscape) =>
                          onChanged(options.copyWith(landscape: landscape)),
                    ),
                  ),
                ],
              ),
              _Labeled(
                label: l10n.exportStyle,
                child: AppChoices(
                  values: const [true, false],
                  labelOf: (traditional) =>
                      traditional ? l10n.styleTraditional : l10n.styleMinimal,
                  selected: options.traditional,
                  layout: ChoiceLayout.equal,
                  onSelected: (traditional) =>
                      onChanged(options.copyWith(traditional: traditional)),
                ),
              ),
            ],
          ),
        ),
        AppListGroup(
          children: [
            AppSwitchTile(
              icon: Icons.account_circle_outlined,
              label: l10n.exportPhotos,
              value: options.showPhotos,
              onChanged: (value) =>
                  onChanged(options.copyWith(showPhotos: value)),
            ),
            AppSwitchTile(
              icon: Icons.date_range_outlined,
              label: l10n.exportYears,
              value: options.showYears,
              onChanged: (value) =>
                  onChanged(options.copyWith(showYears: value)),
            ),
            AppSwitchTile(
              icon: Icons.lock_outline,
              label: l10n.exportHidePrivate,
              value: options.hidePrivate,
              onChanged: (value) =>
                  onChanged(options.copyWith(hidePrivate: value)),
            ),
          ],
        ),
      ],
    );
  }
}

class _Labeled extends StatelessWidget {
  const _Labeled({required this.label, required this.child});

  final String label;
  final Widget child;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    spacing: AppSpacing.xs,
    children: [
      Text(label, style: context.textTheme.labelMedium),
      child,
    ],
  );
}
