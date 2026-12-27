// Xem ảnh toàn màn hình, vuốt ngang để sang ảnh khác, chụm để phóng to.

import 'package:adaptive_platform_ui/adaptive_platform_ui.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_colors.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';
import 'package:material_ui/material_ui.dart' show Icons, InteractiveViewer;

import '../models/heirloom.dart';

class PhotoViewerView extends StatefulWidget {
  const PhotoViewerView({
    super.key,
    required this.photos,
    this.initialIndex = 0,
  });

  final List<Heirloom> photos;
  final int initialIndex;

  @override
  State<PhotoViewerView> createState() => _PhotoViewerViewState();
}

class _PhotoViewerViewState extends State<PhotoViewerView> {
  late final _controller = PageController(initialPage: widget.initialIndex);
  late int _index = widget.initialIndex;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const black = Color(0xFF000000);
    final l10n = context.l10n;
    final style = context.textTheme.labelLarge!.copyWith(
      color: AppColors.onPrimary,
    );
    return AdaptiveScaffold(
      backgroundColor: black,
      body: ColoredBox(
        color: black,
        child: SafeArea(
          child: Column(
            children: [
              Row(
                children: [
                  CupertinoButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: Icon(
                      Icons.close,
                      color: AppColors.onPrimary,
                      semanticLabel: l10n.close,
                    ),
                  ),
                  Expanded(
                    child: Text(
                      l10n.photoIndex(_index + 1, widget.photos.length),
                      textAlign: TextAlign.center,
                      style: style,
                    ),
                  ),
                  const SizedBox(width: 54), // cân với nút đóng
                ],
              ),
              Expanded(
                child: PageView(
                  controller: _controller,
                  onPageChanged: (index) => setState(() => _index = index),
                  children: [
                    for (final photo in widget.photos)
                      InteractiveViewer(
                        maxScale: 4,
                        child: Image.asset(photo.image),
                      ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Text(
                  widget.photos[_index].title,
                  textAlign: TextAlign.center,
                  style: style,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
