// Khung chính sau khi chọn gia tộc: nội dung từng tab và thanh tab ở dưới.

import 'package:adaptive_platform_ui/adaptive_platform_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/features/album/views/heirlooms_view.dart';
import 'package:gia_toc_so/features/event/views/calendar_view.dart';
import 'package:gia_toc_so/features/family_tree/views/family_tree_view.dart';
import 'package:gia_toc_so/features/home/views/home_view.dart';
import 'package:gia_toc_so/features/settings/views/profile_view.dart';

import '../viewmodels/main_tab_view_model.dart';
import 'widgets/main_navigation_bar.dart';

class MainTabsView extends ConsumerStatefulWidget {
  const MainTabsView({super.key});

  @override
  ConsumerState<MainTabsView> createState() => _MainTabsViewState();
}

class _MainTabsViewState extends ConsumerState<MainTabsView> {
  late final _pages = <Widget>[
    HomeView(onSelectTab: _selectTab),
    const FamilyTreeView(),
    const CalendarView(),
    const HeirloomsView(),
    const ProfileView(),
  ];

  void _selectTab(int index) {
    ref.read(mainTabViewModelProvider.notifier).select(index);
    HapticFeedback.heavyImpact();
  }

  @override
  Widget build(BuildContext context) {
    final currentIndex = ref.watch(mainTabViewModelProvider);
    return AdaptiveScaffold(
      minimizeBehavior: TabBarMinimizeBehavior.never,
      backgroundColor: context.theme.scaffoldBackgroundColor,
      bottomNavigationBar: buildMainNavigationBar(
        context,
        selectedIndex: currentIndex,
        onTap: _selectTab,
      ),
      body: _pages[currentIndex],
    );
  }
}
