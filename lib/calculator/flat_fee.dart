import 'package:ignix/core/utils/number_utils.dart';

class FlatFee {
  static String getFlatFee(
    String baseFeeRate,
    String tradingSize,
  ) {
    final result = NumberUtils.multiply(baseFeeRate, tradingSize);
    return NumberUtils.isZero(result) ? "--" : result;
  }
}
