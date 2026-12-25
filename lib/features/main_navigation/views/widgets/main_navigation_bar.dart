import 'package:adaptive_platform_ui/adaptive_platform_ui.dart';
import 'package:flutter/widgets.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:material_ui/material_ui.dart' show Icons;

/// Cấu hình thanh tab của năm màn hình chính.
/// Từ iOS 26 dùng thanh tab native nên icon là tên SF Symbol.
AdaptiveBottomNavigationBar buildMainNavigationBar(
  BuildContext context, {
  required int selectedIndex,
  required ValueChanged<int> onTap,
}) {
  final l10n = context.l10n;
  final native = PlatformInfo.isIOS26OrHigher();
  return AdaptiveBottomNavigationBar(
    selectedIndex: selectedIndex,
    selectedItemColor: PlatformInfo.isIOS ? context.colorScheme.primary : null,
    unselectedItemColor: context.colorScheme.onSurface,
    onTap: onTap,
    items: [
      AdaptiveNavigationDestination(
        label: l10n.tabHome,
        icon: native ? 'house.fill' : Icons.home,
      ),
      AdaptiveNavigationDestination(
        label: l10n.tabTree,
        icon: native
            ? 'point.3.connected.trianglepath.dotted'
            : Icons.account_tree_outlined,
      ),
      AdaptiveNavigationDestination(
        label: l10n.tabCalendar,
        icon: native ? 'calendar' : Icons.calendar_month_outlined,
      ),
      AdaptiveNavigationDestination(
        label: l10n.tabHeirlooms,
        icon: native ? 'photo.on.rectangle' : Icons.photo_library_outlined,
      ),
      AdaptiveNavigationDestination(
        label: l10n.tabProfile,
        icon: native ? 'person.fill' : Icons.person_outline,
      ),
    ],
  );
}
