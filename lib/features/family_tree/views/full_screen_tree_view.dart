// Cây gia phả toàn màn hình, mở từ Screen 12.

import 'package:adaptive_platform_ui/adaptive_platform_ui.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/shared/widgets/app_icon_button.dart';
import 'package:material_ui/material_ui.dart' show Icons;

import '../viewmodels/family_tree_view_model.dart';
import 'widgets/family_tree_canvas.dart';

class FullScreenTreeView extends ConsumerWidget {
  const FullScreenTreeView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final root = ref.watch(treeRootProvider);
    return AdaptiveScaffold(
      backgroundColor: context.theme.scaffoldBackgroundColor,
      body: SafeArea(
        bottom: false,
        child: Stack(
          children: [
            if (root != null)
              Positioned.fill(
                child: FamilyTreeCanvas(
                  root: root,
                  bottomInset: MediaQuery.paddingOf(context).bottom,
                ),
              ),
            Positioned(
              top: AppSpacing.sm,
              right: AppSpacing.lg,
              child: AppIconButton(
                icon: Icons.close,
                label: context.l10n.close,
                onPressed: () => Navigator.of(context).pop(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
