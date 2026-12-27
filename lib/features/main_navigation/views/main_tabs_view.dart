// Khung chính sau khi chọn gia tộc: nội dung từng tab và thanh tab ở dưới.

import 'package:adaptive_platform_ui/adaptive_platform_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/features/album/views/heirlooms_view.dart';
import 'package:gia_toc_so/features/event/views/calendar_view.dart';
import 'package:gia_toc_so/features/home/views/home_view.dart';
import 'package:gia_toc_so/features/settings/views/profile_view.dart';

import 'widgets/main_navigation_bar.dart';

class MainTabsView extends StatefulWidget {
  const MainTabsView({super.key});

  @override
  State<MainTabsView> createState() => _MainTabsViewState();
}

class _MainTabsViewState extends State<MainTabsView> {
  int _currentIndex = 0;

  // Tab Gia phả để trống, thay bằng màn hình thật khi làm tới.
  late final _pages = <Widget>[
    HomeView(onSelectTab: _selectTab),
    const SizedBox.expand(),
    const CalendarView(),
    const HeirloomsView(),
    const ProfileView(),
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
