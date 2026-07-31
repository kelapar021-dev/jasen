import 'package:flutter/material.dart';

class SiakadLogo extends StatelessWidget {
  final double size;
  final Color color;

  const SiakadLogo({super.key, this.size = 48, this.color = Colors.white});

  @override
  Widget build(BuildContext context) {
    return SizedBox(width: size, height: size, child: CustomPaint(painter: _SiakadLogoPainter(color)));
  }
}

class _SiakadLogoPainter extends CustomPainter {
  final Color color;
  _SiakadLogoPainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill
      ..strokeWidth = 1;

    final cx = size.width / 2;
    final cy = size.height / 2;
    final s = size.width / 2;

    final top = Offset(cx, cy - s * 0.7);
    final topRight = Offset(cx + s * 0.6, cy - s * 0.35);
    final bottomRight = Offset(cx + s * 0.6, cy + s * 0.35);
    final bottom = Offset(cx, cy + s * 0.7);
    final bottomLeft = Offset(cx - s * 0.6, cy + s * 0.35);
    final topLeft = Offset(cx - s * 0.6, cy - s * 0.35);

    final frontPath = Path()
      ..moveTo(topLeft.dx, topLeft.dy)
      ..lineTo(top.dx, top.dy)
      ..lineTo(topRight.dx, topRight.dy)
      ..lineTo(bottomRight.dx, bottomRight.dy)
      ..lineTo(bottom.dx, bottom.dy)
      ..lineTo(bottomLeft.dx, bottomLeft.dy)
      ..close();

    final innerPath = Path()
      ..addPolygon([
        Offset(cx - s * 0.3, cy - s * 0.2),
        Offset(cx, cy - s * 0.35),
        Offset(cx + s * 0.3, cy - s * 0.2),
        Offset(cx + s * 0.3, cy + s * 0.2),
        Offset(cx, cy + s * 0.35),
        Offset(cx - s * 0.3, cy + s * 0.2),
      ], true);

    final center = Offset(cx, cy);

    canvas.drawPath(frontPath, paint..style = PaintingStyle.stroke..strokeWidth = s * 0.04);
    canvas.drawPath(innerPath, paint..style = PaintingStyle.stroke..strokeWidth = s * 0.03);

    final linePaint = paint..style = PaintingStyle.stroke..strokeWidth = s * 0.025;
    canvas.drawLine(topLeft, center, linePaint);
    canvas.drawLine(top, center, linePaint);
    canvas.drawLine(topRight, center, linePaint);
    canvas.drawLine(bottomRight, center, linePaint);
    canvas.drawLine(bottom, center, linePaint);
    canvas.drawLine(bottomLeft, center, linePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
