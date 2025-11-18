import 'package:ignix/core/extensions/context_ext.dart';
import 'package:flutter/cupertino.dart';

enum PositionType {
  cross(2),
  isolated(1);

  final int type;

  const PositionType(this.type);
}

class PositionTypeUtils {
  PositionTypeUtils._();

  static PositionType convert(int? positionType) {
    if (positionType == PositionType.isolated.type) {
      return PositionType.isolated;
    } else if (positionType == PositionType.cross.type) {
      return PositionType.cross;
    }
    throw Exception("No match type for position type, $positionType");
  }

  static bool isIsolated(PositionType? positionType) {
    return positionType == PositionType.isolated;
  }

  static bool isCross(PositionType? positionType) {
    return positionType == PositionType.cross;
  }

  static String getTextForType(BuildContext context, PositionType? positionType) {
    if (positionType == PositionType.isolated) {
      return context.text.position_type_isolated;
    } else if (positionType == PositionType.cross) {
      return context.text.position_type_cross;
    }

    throw Exception("No match type for position type, $positionType");
  }
}
