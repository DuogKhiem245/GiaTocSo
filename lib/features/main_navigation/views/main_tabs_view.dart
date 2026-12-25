// Khung chính sau khi chọn gia tộc: nội dung từng tab và thanh tab ở dưới.

import 'package:adaptive_platform_ui/adaptive_platform_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/features/home/views/home_view.dart';

import 'widgets/main_navigation_bar.dart';

class MainTabsView extends StatefulWidget {
  const MainTabsView({super.key});

  @override
  State<MainTabsView> createState() => _MainTabsViewState();
}

class _MainTabsViewState extends State<MainTabsView> {
  int _currentIndex = 0;

  // Các tab còn lại để trống, thay bằng màn hình thật khi làm tới.
  static const _pages = <Widget>[
    HomeView(),
    SizedBox.expand(),
    SizedBox.expand(),
    SizedBox.expand(),
    SizedBox.expand(),
  ];

  void _selectTab(int index) {
    setState(() => _currentIndex = index);
    HapticFeedback.heavyImpact();
  }

  @override
  Widget build(BuildContext context) {
    return AdaptiveScaffold(
      minimizeBehavior: TabBarMinimizeBehavior.never,
      backgroundColor: context.theme.scaffoldBackgroundColor,
      bottomNavigationBar: buildMainNavigationBar(
        context,
        selectedIndex: _currentIndex,
        onTap: _selectTab,
      ),
      body: _pages[_currentIndex],
    );
  }
}
