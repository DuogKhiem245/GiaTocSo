import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_radius.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:gia_toc_so/features/member/models/member.dart';
import 'package:gia_toc_so/features/member/viewmodels/members_view_model.dart';
import 'package:gia_toc_so/shared/widgets/app_icon_button.dart';
import 'package:material_ui/material_ui.dart' show Icons;

import '../../viewmodels/family_tree_view_model.dart';
import 'tree_branch.dart';

/// Vùng xem cây: kéo để di chuyển, chụm để thu phóng, kèm các nút điều khiển.
class FamilyTreeCanvas extends ConsumerStatefulWidget {
  const FamilyTreeCanvas({
    super.key,
    required this.root,
    required this.bottomInset,
    this.onFullScreen,
    this.footer,
  });

  final Member root;

  /// Phần đáy bị che (thanh tab, thanh home).
  final double bottomInset;

  /// Null là đang ở toàn màn hình.
  final VoidCallback? onFullScreen;

  /// Nằm ở góc trái dưới.
  final Widget? footer;

  @override
  ConsumerState<FamilyTreeCanvas> createState() => _FamilyTreeCanvasState();
}

class _FamilyTreeCanvasState extends ConsumerState<FamilyTreeCanvas> {
  static const double _minScale = 0.3;
  static const double _maxScale = 2.5;

  final _transform = TransformationController();
  final _treeKey = GlobalKey();
  final _selectedKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    _centerAfterLayout();
  }

  @override
  void dispose() {
    _transform.dispose();
    super.dispose();
  }

  void _centerAfterLayout() =>
      WidgetsBinding.instance.addPostFrameCallback((_) => _center());

  /// Cây vừa màn hình thì đặt vào giữa, rộng hơn thì đưa người đang chọn
  /// vào giữa.
  void _center() {
    if (!mounted) return;
    final tree = _treeKey.currentContext?.findRenderObject() as RenderBox?;
    final view = context.size;
    if (tree == null || view == null) return;
    const margin = AppSpacing.lg;
    final height = view.height - widget.bottomInset;
    final scale = ((view.width - margin * 2) / tree.size.width).clamp(0.6, 1.0);
    final node = _selectedKey.currentContext?.findRenderObject() as RenderBox?;
    final target = node == null
        ? Offset(tree.size.width / 2, 0)
        : node.localToGlobal(node.size.center(Offset.zero), ancestor: tree);

    double place(double view, double size, double target, double fitted) =>
        size + margin * 2 <= view
        ? fitted
        : (view / 2 - target).clamp(view - size - margin, margin);

    final size = tree.size * scale;
    final x = place(
      view.width,
      size.width,
      target.dx * scale,
      (view.width - size.width) / 2,
    );
    final y = place(height, size.height, target.dy * scale, margin);
    _transform.value = Matrix4.identity()
      ..translateByDouble(x, y, 0, 1)
      ..scaleByDouble(scale, scale, 1, 1);
  }

  /// Thu phóng quanh tâm màn hình.
  void _zoom(double factor) {
    final current = _transform.value.getMaxScaleOnAxis();
    final change = (current * factor).clamp(_minScale, _maxScale) / current;
    final center = context.size!.center(Offset.zero);
    _transform.value =
        (Matrix4.identity()
          ..translateByDouble(center.dx, center.dy, 0, 1)
          ..scaleByDouble(change, change, 1, 1)
          ..translateByDouble(-center.dx, -center.dy, 0, 1)) *
        _transform.value;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    ref.listen(familyTreeViewModelProvider, (_, _) => _centerAfterLayout());
    ref.listen(membersViewModelProvider, (_, _) => _centerAfterLayout());
    return Stack(
      children: [
        Positioned.fill(
          child: InteractiveViewer(
            transformationController: _transform,
            constrained: false,
            boundaryMargin: const EdgeInsets.all(double.infinity),
            minScale: _minScale,
            maxScale: _maxScale,
            child: KeyedSubtree(
              key: _treeKey,
              child: TreeBranch(
                member: widget.root,
                selectedKey: _selectedKey,
                isRoot: true,
              ),
            ),
          ),
        ),
        Positioned(
          right: AppSpacing.lg,
          bottom: widget.bottomInset + AppSpacing.sm,
          child: Container(
            padding: const EdgeInsets.all(AppSpacing.xs),
            decoration: BoxDecoration(
              color: context.colorScheme.surface,
              borderRadius: AppRadius.fullAll,
              border: Border.all(color: context.colorScheme.outline),
            ),
            child: Column(
              spacing: AppSpacing.xs,
              children: [
                AppIconButton(
                  icon: Icons.add,
                  label: l10n.zoomIn,
                  onPressed: () => _zoom(1.25),
                ),
                AppIconButton(
                  icon: Icons.remove,
                  label: l10n.zoomOut,
                  onPressed: () => _zoom(0.8),
                ),
                AppIconButton(
                  icon: Icons.center_focus_strong,
                  label: l10n.centerTree,
                  onPressed: _center,
                ),
                if (widget.onFullScreen != null)
                  AppIconButton(
                    icon: Icons.fullscreen,
                    label: l10n.fullScreen,
                    onPressed: widget.onFullScreen!,
                  ),
              ],
            ),
          ),
        ),
        if (widget.footer != null)
          Positioned(
            left: AppSpacing.lg,
            right: 88, // chừa chỗ cho cột nút
            bottom: widget.bottomInset + AppSpacing.sm,
            child: Align(alignment: Alignment.bottomLeft, child: widget.footer),
          ),
      ],
    );
  }
}
