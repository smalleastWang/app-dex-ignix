import 'dart:ui';

import 'package:ignix/generated/colors.gen.dart';

enum CandlestickStyleType {
  classic(
    ColorName.klineCandlestickStyleClassicUp,
    ColorName.klineCandlestickStyleClassicDown,
  ),
  surf(
    ColorName.klineCandlestickStyleSurfUp,
    ColorName.klineCandlestickStyleSurfDown,
  );

  final Color upColor;
  final Color downColor;

  const CandlestickStyleType(this.upColor, this.downColor);
}
