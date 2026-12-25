// Ảnh vuông bo góc hoặc tròn: ảnh đại diện thành viên, gia huy.

import 'package:flutter/widgets.dart';
import 'package:gia_toc_so/core/theme/app_radius.dart';

class AvatarWidget extends StatelessWidget {
  const AvatarWidget({
    super.key,
    required this.asset,
    required this.size,
    this.borderRadius = AppRadius.mdAll,
  });

  final String asset;
  final double size;
  final BorderRadius borderRadius;

  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: borderRadius,
    child: Image.asset(asset, width: size, height: size, fit: BoxFit.cover),
  );
}
