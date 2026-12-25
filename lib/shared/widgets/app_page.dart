// Khung trang dùng chung: nền, vùng an toàn, cuộn dọc, chạm ngoài để ẩn bàn phím.
// Nội dung luôn cao ít nhất bằng màn hình, nên dùng Spacer trong [child] được.

import 'package:adaptive_platform_ui/adaptive_platform_ui.dart';
import 'package:flutter/widgets.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';

class AppPage extends StatelessWidget {
  const AppPage({super.key, required this.child, this.footer});

  final Widget child;

  /// Phần ghim ở đáy màn hình, không cuộn theo nội dung.
  final Widget? footer;

  static const double _maxWidth = 560;

  @override
  Widget build(BuildContext context) {
    // Không có footer thì nội dung cuộn tràn xuống dưới thanh home.
    final bottom = footer == null ? MediaQuery.paddingOf(context).bottom : 0.0;
    return AdaptiveScaffold(
      backgroundColor: context.theme.scaffoldBackgroundColor,
      body: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
        child: SafeArea(
          bottom: footer != null,
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: _maxWidth),
              child: Column(
                children: [
                  Expanded(
                    child: LayoutBuilder(
                      builder: (context, constraints) => SingleChildScrollView(
                        padding: AppSpacing.pagePadding.copyWith(
                          bottom: bottom,
                        ),
                        child: ConstrainedBox(
                          constraints: BoxConstraints(
                            minHeight: constraints.maxHeight - bottom,
                          ),
                          child: IntrinsicHeight(child: child),
                        ),
                      ),
                    ),
                  ),
                  if (footer != null)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(
                        AppSpacing.pageX,
                        AppSpacing.md,
                        AppSpacing.pageX,
                        AppSpacing.md,
                      ),
                      child: footer,
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
