import 'dart:math';
import 'package:flutter/material.dart';

class LevelPainter extends CustomPainter {
  LevelPainter(this.zAngle, this.xAngle);

  final double zAngle;
  final double xAngle;

  @override
  void paint(Canvas canvas, Size size) {
    var halfHeight = size.height * 0.5;
    var halfWidth = size.width * 0.5;

    var hatchPaint = Paint()
      ..strokeWidth = 2
      ..color = Colors.black54;

    // Hatch lines on left/right of the screen
    var hatchLength = 50.0;
    canvas.drawLine(
        Offset(0.0, halfHeight), Offset(hatchLength, halfHeight), hatchPaint);
    canvas.drawLine(Offset(size.width - hatchLength, halfHeight),
        Offset(size.width, halfHeight), hatchPaint);

    // Top/bottom of the screen
    canvas.drawLine(
        Offset(halfWidth, 0.0), Offset(halfWidth, hatchLength), hatchPaint);
    canvas.drawLine(Offset(halfWidth, size.height - hatchLength),
        Offset(halfWidth, size.height), hatchPaint);

    // Rotates the upcoming level line
    canvas.translate(halfWidth, halfHeight);
    canvas.rotate(xAngle);
    canvas.translate(-halfWidth, -halfHeight);

    // Prepare level line
    var paint = Paint()
      ..strokeWidth = 4
      ..color = Colors.black;

    var y = size.height * sin(zAngle - (pi/3));
    var p1 = Offset(-size.height, y);
    var p2 = Offset(size.height, y);

    canvas.drawLine(p1, p2, paint);
  }

  @override
  bool shouldRepaint(covariant LevelPainter old) =>
      old.zAngle != zAngle || old.xAngle != xAngle;
}