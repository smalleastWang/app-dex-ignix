import 'package:ignix/core/utils/number_utils.dart';

class SlippageFee {
  static String getSlippageFee(
    String tradingSizeOfU,
    String priceImpactScalar,
    String maxSlippage,
    String fixedSlippage,
    String collateralPrice,
  ) {
    final slipPageFeeRate = NumberUtils.add(
      NumberUtils.multiply(NumberUtils.divide(tradingSizeOfU, priceImpactScalar), maxSlippage),
      fixedSlippage,
    );

    final slippageFee = NumberUtils.divide(NumberUtils.multiply(slipPageFeeRate, tradingSizeOfU), collateralPrice);

    return NumberUtils.isZero(slippageFee) ? "--" : slippageFee;
  }
}
