import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gia_toc_so/shared/widgets/app_list_group.dart';

import '../../models/app_settings.dart';
import '../../viewmodels/settings_view_model.dart';

/// Dòng bật/tắt một cài đặt, tự đọc và lưu giá trị.
class SettingsSwitch extends ConsumerWidget {
  const SettingsSwitch(
    this.toggle, {
    super.key,
    required this.icon,
    required this.label,
    this.subtitle,
    this.confirm,
  });

  final AppToggle toggle;
  final IconData icon;
  final String label;
  final String? subtitle;

  /// Hỏi lại trước khi đổi, trả về false thì giữ nguyên.
  final Future<bool> Function()? confirm;

  @override
  Widget build(BuildContext context, WidgetRef ref) => AppSwitchTile(
    icon: icon,
    label: label,
    subtitle: subtitle,
    value: ref.watch(settingsViewModelProvider).enabled.contains(toggle),
    onChanged: (on) async {
      if (confirm != null && !await confirm!()) return;
      ref.read(settingsViewModelProvider.notifier).setToggle(toggle, on);
    },
  );
}
