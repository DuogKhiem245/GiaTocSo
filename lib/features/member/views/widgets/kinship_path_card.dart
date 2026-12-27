import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_colors.dart';
import 'package:gia_toc_so/core/theme/app_radius.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/features/family_tree/views/family_tree_view.dart';
import 'package:gia_toc_so/shared/widgets/app_section_card.dart';
import 'package:gia_toc_so/shared/widgets/app_small_button.dart';
import 'package:material_ui/material_ui.dart' show Icons;

import '../../models/kinship.dart';
import '../../models/member.dart';
import '../../viewmodels/members_view_model.dart';

/// Sơ đồ từ tổ tiên chung xuống hai người.
class KinshipPathCard extends ConsumerWidget {
  const KinshipPathCard({
    super.key,
    required this.a,
    required this.b,
    required this.kinship,
  });

  final Member a;
  final Member b;
  final Kinship kinship;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final isYou = ref.watch(currentMemberProvider)?.id == a.id;
    final ancestor = kinship.ancestor;
    Widget box(KinStep step) => _StepBox(
      name: step.member.name,
      note:
          step.term ??
          (isYou ? l10n.you : l10n.generationValue(step.member.generation)),
      highlighted: step.member.id == a.id || step.member.id == b.id,
    );
    Widget column(List<KinStep> steps) => Column(
      children: [
        for (final (index, step) in steps.indexed) ...[
          if (index > 0 || ancestor != null) const _Line(),
          box(step),
        ],
      ],
    );

    return AppSectionCard(
      title: l10n.relationPath,
      children: [
        Container(
          padding: const EdgeInsets.all(AppSpacing.md),
          decoration: BoxDecoration(
            color: context.theme.scaffoldBackgroundColor,
            borderRadius: AppRadius.mdAll,
            border: Border.all(color: context.colorScheme.outline),
          ),
          child: Column(
            children: [
              if (ancestor != null) box(ancestor),
              if (kinship.pathToA.isNotEmpty && kinship.pathToB.isNotEmpty) ...[
                const _Line(),
                // Vạch ngang dài nửa khung, nối giữa cột trái với cột phải.
                FractionallySizedBox(
                  widthFactor: 0.5,
                  child: Container(height: 2, color: AppColors.accent),
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (final path in [kinship.pathToA, kinship.pathToB])
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.xs,
                          ),
                          child: column(path),
                        ),
                      ),
                  ],
                ),
              ] else
                column([...kinship.pathToA, ...kinship.pathToB]),
            ],
          ),
        ),
        AppSmallButton(
          label: l10n.viewOnFamilyTree,
          icon: Icons.account_tree_outlined,
          onPressed: () => showOnFamilyTree(context, ref, b),
        ),
      ],
    );
  }
}

class _Line extends StatelessWidget {
  const _Line();

  @override
  Widget build(BuildContext context) =>
      Container(width: 2, height: 14, color: AppColors.accent);
}

class _StepBox extends StatelessWidget {
  const _StepBox({
    required this.name,
    required this.note,
    required this.highlighted,
  });

  final String name;
  final String note;
  final bool highlighted;

  @override
  Widget build(BuildContext context) {
    final colors = context.colorScheme;
    final text = context.textTheme;
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: highlighted ? colors.primaryContainer : colors.surface,
        borderRadius: AppRadius.smAll,
        border: Border.all(
          color: highlighted ? context.highlightColor : colors.outline,
        ),
      ),
      child: Column(
        children: [
          Text(name, textAlign: TextAlign.center, style: text.labelMedium),
          Text(
            note,
            textAlign: TextAlign.center,
            style: text.bodySmall!.copyWith(
              color: highlighted ? colors.onSurface : null,
            ),
          ),
        ],
      ),
    );
  }
}
