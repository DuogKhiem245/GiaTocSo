// Icon nằm trong ô vuông bo góc, nền primary nhạt.

import 'package:flutter/widgets.dart';
import 'package:gia_toc_so/core/extensions/context_extensions.dart';
import 'package:gia_toc_so/core/theme/app_radius.dart';

class AppIconBox extends StatelessWidget {
  const AppIconBox({super.key, required this.icon, this.size = 44});

  final IconData icon;
  final double size;

  @override
  Widget build(BuildContext context) => Container(
    width: size,
    height: size,
    decoration: BoxDecoration(
      color: context.colorScheme.primaryContainer,
      borderRadius: AppRadius.mdAll,
    ),
    child: Icon(icon, size: size / 2, color: context.highlightColor),
  );
}
