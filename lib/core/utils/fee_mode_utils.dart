import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/core/extensions/dynamic_ext.dart';
import 'package:flutter/cupertino.dart';
import 'package:talker/talker.dart';

enum FeeMode {
  profitShare(2),
  flat(1),
  zero(0); // 不是订单交易的流水为 0

  final int type;

  const FeeMode(this.type);
}

class FeeModeUtils {
  FeeModeUtils._();

  static FeeMode convert(int? feeModeType) {
    if (feeModeType == FeeMode.profitShare.type) {
      return FeeMode.profitShare;
    } else if (feeModeType == FeeMode.flat.type) {
      return FeeMode.flat;
    } else if (feeModeType == FeeMode.zero.type) {
      return FeeMode.zero;
    }
    "No match type for fee mode, $feeModeType".log(level: LogLevel.error);
    return FeeMode.flat;
  }

  static bool isProfitShare(FeeMode? feedModeType) {
    return feedModeType == FeeMode.profitShare;
  }

  static bool isFlat(FeeMode? feedModeType) {
    return feedModeType == FeeMode.flat;
  }

  static bool isZero(FeeMode? feedModeType) {
    return feedModeType == FeeMode.zero;
  }

  static String getTextForMode(BuildContext context, FeeMode? mode) {
    if (mode == FeeMode.profitShare) {
      return context.text.fee_mode_pnl;
    } else if (mode == FeeMode.flat) {
      return context.text.fee_mode_flat;
    } else if (mode == FeeMode.zero) {
      return "";
    }

    "No match type for fee mode, $mode".log(level: LogLevel.error);
    return "";
  }
}
