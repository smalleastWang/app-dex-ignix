import 'package:flutter/cupertino.dart';

class UiSizeBox {
  UiSizeBox._();

  static SizedBox gapVertical(double gap) => SizedBox(height: gap);

  static SizedBox gapHorizontal(double gap) => SizedBox(width: gap);
}
