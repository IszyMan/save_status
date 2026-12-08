import 'dart:math' as math;

import 'package:flutter/material.dart';

class StatusIcon extends StatelessWidget {
  final bool selected;

  const StatusIcon({
    super.key,
    this.selected = false,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 36,
      height: 36,
      child: CustomPaint(
        painter: _StatusIconPainter(
          color: IconTheme.of(context).color ?? Colors.white,
        ),
      ),
    );
  }
}

class _StatusIconPainter extends CustomPainter {
  final Color color;

  const _StatusIconPainter({
    required this.color,
  });

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.scale(size.width / 36, size.height / 36);

    final stroke = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    final fill = Paint()
      ..color = color
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    const center = Offset(18, 18);
    const radius = 12.5;

    final outerRect = Rect.fromCircle(
      center: center,
      radius: radius,
    );

    double radians(double degrees) => degrees * math.pi / 180;

    // Solid centre.
    canvas.drawCircle(center, 7, fill);

    // Top segment.
    canvas.drawArc(
      outerRect,
      radians(-112),
      radians(42),
      false,
      stroke,
    );

    // Right segment.
    canvas.drawArc(
      outerRect,
      radians(-43),
      radians(78),
      false,
      stroke,
    );

    // Lower-left outline with a chat tail.
    final bubble = Path()
      ..arcTo(
        outerRect,
        radians(58),
        radians(58),
        true,
      )
      ..lineTo(6, 29.5)
      ..lineTo(
        center.dx + radius * math.cos(radians(151)),
        center.dy + radius * math.sin(radians(151)),
      )
      ..arcTo(
        outerRect,
        radians(151),
        radians(59),
        false,
      );

    canvas.drawPath(bubble, stroke);

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _StatusIconPainter oldDelegate) {
    return oldDelegate.color != color;
  }
}