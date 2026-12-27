import 'package:flutter/widgets.dart';
import 'package:gia_toc_so/core/theme/app_radius.dart';
import 'package:qr/qr.dart' as qr;

/// Mã QR. Luôn là ô đen trên nền trắng, kể cả ở giao diện tối, để máy quét
/// đọc được.
class QrCode extends StatelessWidget {
  const QrCode({super.key, required this.data, required this.size});

  final String data;
  final double size;

  @override
  Widget build(BuildContext context) => Container(
    width: size,
    height: size,
    // Chừa viền trắng quanh mã, cần có để quét.
    padding: EdgeInsets.all(size / 12),
    decoration: const BoxDecoration(
      color: Color(0xFFFFFFFF),
      borderRadius: AppRadius.lgAll,
    ),
    child: CustomPaint(painter: _QrPainter(data)),
  );
}

class _QrPainter extends CustomPainter {
  _QrPainter(this.data)
    : _image = qr.QrImage(
        qr.QrCode.fromData(
          data: data,
          errorCorrectLevel: qr.QrErrorCorrectLevel.M,
        ),
      );

  final String data;
  final qr.QrImage _image;

  @override
  void paint(Canvas canvas, Size size) {
    // Không khử răng cưa để giữa các ô không có khe hở.
    final paint = Paint()
      ..color = const Color(0xFF000000)
      ..isAntiAlias = false;
    final cell = size.width / _image.moduleCount;
    for (var row = 0; row < _image.moduleCount; row++) {
      for (var col = 0; col < _image.moduleCount; col++) {
        if (_image.isDark(row, col)) {
          canvas.drawRect(
            Rect.fromLTWH(col * cell, row * cell, cell, cell),
            paint,
          );
        }
      }
    }
  }

  @override
  bool shouldRepaint(_QrPainter oldDelegate) => oldDelegate.data != data;
}
