import 'package:ignix/core/extensions/string_ext.dart';
import 'package:flutter/cupertino.dart';

class NumberColorText extends StatelessWidget {
  final String? numberString;
  final TextStyle upTextStyle;
  final TextStyle downTextStyle;
  final TextStyle defaultTextStyle;

  final String? prefix;
  final String? suffix;

  const NumberColorText(
    this.numberString,
    this.upTextStyle,
    this.downTextStyle,
    this.defaultTextStyle, {
    super.key,
    this.prefix,
    this.suffix,
  });

  @override
  Widget build(BuildContext context) {
    if (numberString.isNullOrEmpty() || numberString == "--") {
      return "--".toText2(defaultTextStyle);
    } else {
      double number = double.tryParse(numberString!) ?? 0;
      TextStyle style = number < 0 ? downTextStyle : upTextStyle;
      return "${prefix ?? ""}$numberString${suffix ?? ""}".toText2(style);
    }
  }
}
