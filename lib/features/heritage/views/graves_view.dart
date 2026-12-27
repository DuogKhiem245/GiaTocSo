// Screen 26 – Danh sách mộ phần.

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/shared/widgets/app_back_header.dart';
import 'package:gia_toc_so/shared/widgets/app_card.dart';
import 'package:gia_toc_so/shared/widgets/app_choices.dart';
import 'package:gia_toc_so/shared/widgets/app_dialogs.dart';
import 'package:gia_toc_so/shared/widgets/app_empty_state.dart';
import 'package:gia_toc_so/shared/widgets/app_filter_pill.dart';
import 'package:gia_toc_so/shared/widgets/app_icon_button.dart';
import 'package:gia_toc_so/shared/widgets/app_page.dart';
import 'package:gia_toc_so/shared/widgets/app_search_field.dart';
import 'package:material_ui/material_ui.dart' show Icons;

import '../models/grave.dart';
import '../viewmodels/heritage_view_model.dart';
import 'widgets/grave_card.dart';

class GravesView extends ConsumerStatefulWidget {
  const GravesView({super.key});

  @override
  ConsumerState<GravesView> createState() => _GravesViewState();
}

class _GravesViewState extends ConsumerState<GravesView> {
  String _query = '';
  int _generation = 0; // 0 là tất cả
  int _branch = 0;
  String _province = ''; // rỗng là tất cả
  bool _showMap = false;

  bool _matches(Grave grave) =>
      grave.name.toLowerCase().contains(_query) &&
      (_generation == 0 || grave.generation == _generation) &&
      (_branch == 0 || grave.branch == _branch) &&
      (_province.isEmpty || grave.province == _province);

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final graves = ref.watch(gravesProvider);
    return AppPage(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.md,
        children: [
          AppBackHeader(
            title: l10n.ancestralGraves,
            actions: [
              AppIconButton(
                icon: Icons.add,
                label: l10n.addGrave,
                onPressed: () => showComingSoon(context),
              ),
            ],
          ),
          if (graves.isEmpty)
            AppEmptyState(
              icon: Icons.landscape_outlined,
              title: l10n.noGravesTitle,
              body: l10n.noGravesBody,
            )
          else
            ..._list(graves),
          AppGap.vSm,
        ],
      ),
    );
  }

  List<Widget> _list(List<Grave> graves) {
    final l10n = context.l10n;
    final text = context.textTheme;
    final found = graves.where(_matches).toList();
    return [
      AppSearchField(
        placeholder: l10n.graveSearchHint,
        onChanged: (value) =>
            setState(() => _query = value.trim().toLowerCase()),
      ),
      SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        clipBehavior: Clip.none,
        child: Row(
          spacing: AppSpacing.sm,
          children: [
            AppSelectPill(
              title: l10n.generation,
              value: _generation,
              options: [
                0,
                ...{for (final grave in graves) grave.generation},
              ],
              labelOf: (value) => value == 0
                  ? l10n.allGenerations
                  : l10n.generationOrdinal(value),
              onChanged: (value) => setState(() => _generation = value),
            ),
            AppSelectPill(
              title: l10n.branch,
              value: _branch,
              options: [
                0,
                ...{for (final grave in graves) grave.branch},
              ],
              labelOf: (value) =>
                  value == 0 ? l10n.allBranches : l10n.branchValue(value),
              onChanged: (value) => setState(() => _branch = value),
            ),
            AppSelectPill(
              title: l10n.place,
              value: _province,
              options: [
                '',
                ...{for (final grave in graves) grave.province},
              ],
              labelOf: (value) => value.isEmpty ? l10n.allPlaces : value,
              onChanged: (value) => setState(() => _province = value),
            ),
          ],
        ),
      ),
      AppChoices(
        values: const [false, true],
        labelOf: (map) => map ? l10n.map : l10n.viewAsList,
        selected: _showMap,
        layout: ChoiceLayout.equal,
        onSelected: (map) => setState(() => _showMap = map),
      ),
      if (found.isEmpty)
        Padding(
          padding: const EdgeInsets.all(AppSpacing.xxl),
          child: Text(
            l10n.noGraveFound,
            textAlign: TextAlign.center,
            style: text.bodySmall,
          ),
        )
      else if (_showMap)
        // TODO: thay bằng bản đồ thật.
        AppCard(
          child: AppEmptyState(
            icon: Icons.map_outlined,
            title: l10n.graveMapTitle,
            body: l10n.graveMapBody(found.length),
          ),
        )
      else
        for (final grave in found) GraveCard(grave: grave),
    ];
  }
}
