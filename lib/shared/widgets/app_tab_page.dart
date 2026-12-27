// Khung nội dung của một tab: vùng an toàn, cuộn dọc, chừa chỗ cho thanh tab.

import 'package:flutter/widgets.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_spacing.dart';

class AppTabPage extends StatelessWidget {
  const AppTabPage({super.key, required this.children});

  final List<Widget> children;

  /// Thanh tab nổi đè lên nội dung nên cần chừa thêm ở đáy.
  static const double _tabBarHeight = 96;

  @override
  Widget build(BuildContext context) => GestureDetector(
    behavior: HitTestBehavior.opaque,
    onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
    child: SafeArea(
      bottom: false,
      child: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: AppSpacing.pagePadding.copyWith(
              top: AppSpacing.sm,
              bottom: MediaQuery.paddingOf(context).bottom + _tabBarHeight,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: AppSpacing.lg,
              children: children,
            ),
          ),
        ),
      ),
    ),
  );
}

/// Đầu trang của tab: tiêu đề, dòng phụ và các nút bên phải.
class AppTabHeader extends StatelessWidget {
  const AppTabHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.actions = const [],
  });

  final String title;
  final String? subtitle;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    final text = context.textTheme;
    return Row(
      spacing: AppSpacing.sm,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: text.headlineLarge),
              if (subtitle != null) Text(subtitle!, style: text.bodySmall),
            ],
          ),
        ),
        ...actions,
      ],
    );
  }
}
