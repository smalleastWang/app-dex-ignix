
import 'package:flutter/material.dart';

class DashedUnderlineInputBorder extends InputBorder {
  final double strokeWidth;
  final Color color;
  final List<double> dashPattern;

  const DashedUnderlineInputBorder({
    BorderSide borderSide = const BorderSide(width: 1, color: Colors.grey),
    this.strokeWidth = 1,
    this.color = Colors.grey,
    this.dashPattern = const [5, 3],
    BorderRadius borderRadius = BorderRadius.zero,
  }) : super(borderSide: borderSide);

  @override
  InputBorder copyWith({BorderSide? borderSide}) {
    return DashedUnderlineInputBorder(borderSide: borderSide ?? this.borderSide);
  }

  @override
  EdgeInsetsGeometry get dimensions => EdgeInsets.only(bottom: strokeWidth);

  @override
  Path getInnerPath(Rect rect, {TextDirection? textDirection}) {
    return Path()..addRect(rect.deflate(borderSide.width));
  }

  @override
  Path getOuterPath(Rect rect, {TextDirection? textDirection}) {
    return Path()..addRect(rect);
  }

  @override
  void paint(
      Canvas canvas,
      Rect rect, {
        double? gapStart,
        double gapExtent = 0,
        double gapPercentage = 0,
        TextDirection? textDirection,
      }) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;

    final lineY = rect.bottom - strokeWidth / 2;
    double startX = rect.left;
    final endX = rect.right;

    while (startX < endX) {
      final dashEndX = startX + dashPattern[0];
      canvas.drawLine(
        Offset(startX, lineY),
        Offset(dashEndX.clamp(rect.left, endX), lineY),
        paint,
      );
      startX += dashPattern[0] + dashPattern[1];
    }
  }

  @override
  bool get isOutline => false;

  @override
  DashedUnderlineInputBorder scale(double t) {
    return DashedUnderlineInputBorder(
      borderSide: borderSide.scale(t),
      strokeWidth: strokeWidth * t,
      color: color,
      dashPattern: dashPattern,
    );
  }
}