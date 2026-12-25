import 'package:flutter/widgets.dart';
import 'package:gia_toc_so/core/constants/assets_path.dart';

/// Họa tiết hoa sen và mây ở hai góc màn hình splash.
class SplashMotifs extends StatelessWidget {
  const SplashMotifs({super.key});

  @override
  Widget build(BuildContext context) => Stack(
    children: [
      Positioned(
        top: -32,
        left: -32,
        child: Image.asset(AppAssets.motifTopLeft, width: 160, height: 160),
      ),
      Positioned(
        right: -32,
        bottom: -32,
        child: Image.asset(AppAssets.motifBottomRight, width: 180, height: 180),
      ),
    ],
  );
}
