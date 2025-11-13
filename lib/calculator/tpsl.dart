import 'package:iginx/core/utils/number_utils.dart';
import 'package:iginx/core/utils/fee_mode_utils.dart';
import 'package:iginx/core/utils/order_way_utils.dart';
import 'package:iginx/core/utils/tpsl_type_utils.dart';
import 'package:iginx/core/extensions/context_ext.dart';
import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'tpsl.freezed.dart';

/// 交易类型
enum TradeType {
  takeProfit, // 止盈
  stopLoss, // 止损
}

/// 订单状态
enum OrderPosition {
  opening, // 开仓时
  position, // 仓位上
}

/// 止盈止损阈值常量
class TpSlThresholdConstants {
  TpSlThresholdConstants._();

  /// 止盈阈值百分比 0.1%
  static const String takeProfitPercentage = "0.001";

  /// 止损阈值百分比 0.1%
  static const String stopLossPercentage = "0.001";
}

/// 止盈/止损价格 , TP / SL , Take profit / stop loss

/// 根据用户输入的 PNL 计算开多仓或开空仓时的若需要达到该 PNL 时的交易对价格
class TpslPnlToPrice {
  TpslPnlToPrice._();

  /// 多仓止盈平仓价格 = (止盈金额 / 仓位大小 + 1) × 持仓均价
  /// 多仓止盈：通过 PnL 金额计算平仓价格
  static String calculateLongTpByPnl({
    required String takeProfitAmount,
    required String positionSize,
    required String entryPrice,
  }) {
    try {
      final tp = Decimal.parse(takeProfitAmount);
      final size = Decimal.parse(positionSize);
      final price = Decimal.parse(entryPrice);

      final result = ((tp / size).toDecimal(scaleOnInfinitePrecision: 10) + Decimal.one) * price;
      return result.toString();
    } catch (error) {
      return "0";
    }
  }

  /// 空仓止盈平仓价格 = (1 - 止盈金额 / 仓位大小) × 持仓均价
  /// 空仓止盈：通过 PnL 金额计算平仓价格
  static String calculateShortTpByPnl({
    required String takeProfitAmount,
    required String positionSize,
    required String entryPrice,
  }) {
    try {
      final tp = Decimal.parse(takeProfitAmount);
      final size = Decimal.parse(positionSize);
      final price = Decimal.parse(entryPrice);

      final result = (Decimal.one - (tp / size).toDecimal(scaleOnInfinitePrecision: 10)) * price;
      return result.toString();
    } catch (error) {
      return "0";
    }
  }

  /// 多仓止损价格 = (1 - 亏损金额 / (保证金 × 杠杆)) × 开仓价 / (1 - min(buffer, 0.001))
  /// 多仓止损：通过亏损金额计算止损价格
  /// 小于 0 ，直接返回 0
  static String calculateLongSlByLoss({
    required String lossAmount,
    required String margin,
    required String leverage,
    required String entryPrice,
    required String bufferRate,
  }) {
    try {
      final loss = Decimal.parse(lossAmount);
      final marginDecimal = Decimal.parse(margin);
      final lev = Decimal.parse(leverage);
      final price = Decimal.parse(entryPrice);
      final buffer = Decimal.parse(bufferRate);
      final minBuffer = buffer < Decimal.parse('0.001') ? buffer : Decimal.parse('0.001');

      final factor = Decimal.one - (loss / (marginDecimal * lev)).toDecimal(scaleOnInfinitePrecision: 10);
      final result = (factor * price / (Decimal.one - minBuffer)).toDecimal(scaleOnInfinitePrecision: 10);
      if (result < Decimal.zero) {
        return "0";
      } else {
        return result.toString();
      }
    } catch (error) {
      return "0";
    }
  }

  /// 空仓止损价格 = (1 + 亏损金额 / (保证金 × 杠杆)) × 开仓价 / (1 + min(buffer, 0.001))
  /// 空仓止损：通过亏损金额计算止损价格
  static String calculateShortSlByLoss({
    required String lossAmount,
    required String margin,
    required String leverage,
    required String entryPrice,
    required String bufferRate,
  }) {
    try {
      final loss = Decimal.parse(lossAmount);
      final marginDecimal = Decimal.parse(margin);
      final lev = Decimal.parse(leverage);
      final price = Decimal.parse(entryPrice);
      final buffer = Decimal.parse(bufferRate);
      final minBuffer = buffer < Decimal.parse('0.001') ? buffer : Decimal.parse('0.001');

      final factor = Decimal.one + (loss / (marginDecimal * lev)).toDecimal(scaleOnInfinitePrecision: 10);
      final result = (factor * price / (Decimal.one + minBuffer)).toDecimal(scaleOnInfinitePrecision: 10);
      if (result < Decimal.one) {
        return "0";
      } else {
        return result.toString();
      }
    } catch (error) {
      return "0";
    }
  }
}

/// 根据用户输入的 Price 计算开多仓或开空仓时达到该 Price 后，可以得到的 PNL
class TpslPriceToPnl {
  TpslPriceToPnl._();

  /// 多仓止盈：通过目标价格计算 PnL
  static String calculateLongTpByPrice({
    required String tpPrice,
    required String positionSize,
    required String entryPrice,
  }) {
    final tp = Decimal.parse(tpPrice);
    final size = Decimal.parse(positionSize);
    final entry = Decimal.parse(entryPrice);

    final pnl = size * ((tp / entry).toDecimal(scaleOnInfinitePrecision: 10) - Decimal.one);
    return pnl.toString();
  }

  /// 空仓止盈：通过目标价格计算 PnL
  static String calculateShortTpByPrice({
    required String tpPrice,
    required String positionSize,
    required String entryPrice,
  }) {
    final tp = Decimal.parse(tpPrice);
    final size = Decimal.parse(positionSize);
    final entry = Decimal.parse(entryPrice);

    final pnl = size * (Decimal.one - (tp / entry).toDecimal(scaleOnInfinitePrecision: 10));
    return pnl.toString();
  }

  /// 多仓止损：通过止损价格计算亏损金额
  static String calculateLongSlByPrice({
    required String stopLossPrice,
    required String positionSize,
    required String entryPrice,
  }) {
    final sl = Decimal.parse(stopLossPrice);
    final size = Decimal.parse(positionSize);
    final entry = Decimal.parse(entryPrice);

    final pnl = size * ((sl / entry).toDecimal(scaleOnInfinitePrecision: 10) - Decimal.one);
    return pnl.toString();
  }

  /// 空仓止损：通过止损价格计算亏损金额
  static String calculateShortSlByPrice({
    required String stopLossPrice,
    required String positionSize,
    required String entryPrice,
  }) {
    final sl = Decimal.parse(stopLossPrice);
    final size = Decimal.parse(positionSize);
    final entry = Decimal.parse(entryPrice);

    final pnl = size * (Decimal.one - (sl / entry).toDecimal(scaleOnInfinitePrecision: 10));
    return pnl.toString();
  }
}

/// 止盈止损校验器
///
/// 使用示例：
/// ```dart
/// // 方式1: 直接创建校验器
/// final validator = TpSlValidator(
///   orderWay: OrderWay.openLong,
///   type: TradeType.takeProfit,
///   inputMode: TpSlType.pnl,
///   feeMode: FeeMode.profitShare,
///   orderStatus: OrderStatus.opening,
/// );
///
/// final result = validator.validate(
///   context: context,
///   inputValue: "100",
///   margin: "1000",
///   leverage: "10",
/// );
///
/// if (result.isValid) {
///   print("校验成功");
/// } else {
///   print("校验失败: ${result.errorMessage}");
///   if (result.threshold != null) {
///     print("阈值: ${result.threshold}");
///   }
/// }
///
/// // 方式2: 使用工厂方法（推荐）
/// final validator2 = TpSlValidatorFactory.openLongTakeProfit(
///   inputMode: TpSlType.pnl,
///   feeMode: FeeMode.profitShare,
/// );
///
/// final result2 = validator2.validate(
///   context: context,
///   inputValue: "100",
///   margin: "1000",
///   leverage: "10",
/// );
///
/// // 方式3: 价格模式校验
/// final priceValidator = TpSlValidatorFactory.positionLongTakeProfit(
///   inputMode: TpSlType.price,
///   feeMode: FeeMode.flat,
/// );
///
/// final priceResult = priceValidator.validate(
///   context: context,
///   inputValue: "50000",
///   referencePrice: "45000",
/// );
/// ```
class TpSlValidator {
  final OrderWay orderWay;
  final TradeType type;
  final TpSlType tpslType;
  final FeeMode feeMode;
  final OrderPosition orderPosition;

  const TpSlValidator({
    required this.orderWay,
    required this.type,
    required this.tpslType,
    required this.feeMode,
    required this.orderPosition,
  });

  /// 执行校验
  TpSlValidationResult validate({
    required BuildContext context,
    required String inputValue,
    String? margin,
    String? leverage,
    String? price, // 订单价格或当前价格
  }) {
    try {
      // 根据不同模式执行不同的校验逻辑
      switch (tpslType) {
        case TpSlType.pnl:
          return _validatePnlMode(context, inputValue, margin, leverage);
        case TpSlType.price:
          return _validatePriceMode(context, inputValue, price);
      }
    } catch (e) {
      return TpSlValidationResult(
        isValid: false,
        errorMessage: "校验参数错误",
      );
    }
  }

  /// PNL模式校验
  TpSlValidationResult _validatePnlMode(BuildContext context, String inputValue, String? margin, String? leverage) {
    if (margin == null || leverage == null) {
      return TpSlValidationResult(
        isValid: false,
        errorMessage: "PNL模式需要提供保证金和杠杆参数",
      );
    }

    final threshold = _calculatePnlThreshold(margin, leverage);
    final isValid = _checkPnlValue(inputValue, threshold);

    return TpSlValidationResult(
      isValid: isValid,
      errorMessage: isValid ? null : _getPnlErrorMessage(context, threshold),
      threshold: threshold,
    );
  }

  /// 价格模式校验
  TpSlValidationResult _validatePriceMode(BuildContext context, String inputValue, String? referencePrice) {
    if (referencePrice == null) {
      return TpSlValidationResult(
        isValid: false,
        errorMessage: "价格模式需要提供参考价格",
      );
    }

    final threshold = _calculatePriceThreshold(referencePrice);
    final isValid = _checkPriceValue(inputValue, threshold, referencePrice);

    return TpSlValidationResult(
      isValid: isValid,
      errorMessage: isValid ? null : _getPriceErrorMessage(context),
      threshold: threshold,
    );
  }

  /// 计算PNL模式阈值
  String _calculatePnlThreshold(String margin, String leverage) {
    switch (feeMode) {
      case FeeMode.profitShare:
        final percentage = type == TradeType.takeProfit
            ? TpSlThresholdConstants.takeProfitPercentage
            : TpSlThresholdConstants.stopLossPercentage;
        // PNL模式下，所有情况都是正数阈值（应大于该值）
        return TpSlCalculationHelper.calculateMarginLeveragePercentage(margin, leverage, percentage);

      case FeeMode.flat:
        return "0"; // 固定费用模式阈值为0
      case FeeMode.zero:
        return "0"; // 零费用模式阈值为0
    }
  }

  /// 计算价格模式阈值
  String? _calculatePriceThreshold(String referencePrice) {
    switch (feeMode) {
      case FeeMode.profitShare:
        // 仓位上的止损直接使用当前价格，不加百分比偏移
        if (orderPosition == OrderPosition.position && type == TradeType.stopLoss) {
          return null; // 直接比较当前价格
        }

        // 其他情况使用百分比偏移
        final percentage = type == TradeType.takeProfit
            ? TpSlThresholdConstants.takeProfitPercentage
            : TpSlThresholdConstants.stopLossPercentage;
        final isLong = OrderWayUtils.isLong(orderWay);
        final isAdd = (isLong && type == TradeType.takeProfit) || (!isLong && type == TradeType.stopLoss);
        return TpSlCalculationHelper.calculatePriceWithPercentage(referencePrice, percentage, isAdd);

      case FeeMode.flat:
        return null; // 固定费用模式直接比较，无需计算阈值
      case FeeMode.zero:
        return null; // 零费用模式直接比较，无需计算阈值
    }
  }

  /// 检查PNL值
  bool _checkPnlValue(String inputValue, String threshold) {
    final comparison = NumberUtils.compareStringNumbers(inputValue, threshold);

    // PNL模式下，所有情况都应该大于阈值
    return comparison == CompareResult.greater;
  }

  /// 检查价格值
  bool _checkPriceValue(String inputValue, String? threshold, String referencePrice) {
    final String compareValue = threshold ?? referencePrice;
    final comparison = NumberUtils.compareStringNumbers(inputValue, compareValue);

    // 根据交易方向和类型决定比较逻辑
    final isLong = OrderWayUtils.isLong(orderWay);
    if ((isLong && type == TradeType.takeProfit) || (!isLong && type == TradeType.stopLoss)) {
      return comparison == CompareResult.greater; // 应该大于参考值
    } else {
      return comparison == CompareResult.less; // 应该小于参考值
    }
  }

  /// 获取PNL模式错误信息
  String _getPnlErrorMessage(BuildContext context, String threshold) {
    final isLong = OrderWayUtils.isLong(orderWay);
    final isTakeProfit = type == TradeType.takeProfit;
    final isOpening = orderPosition == OrderPosition.opening;

    // 根据不同的组合获取对应的国际化文案
    switch (feeMode) {
      case FeeMode.profitShare:
        if (isOpening) {
          if (isLong && isTakeProfit) {
            return context.text
                .trade_failure_open_long_order_take_profit_limit_with_pnl_mode_profit_share_mode(threshold);
          } else if (!isLong && isTakeProfit) {
            return context.text
                .trade_failure_open_short_order_take_profit_limit_with_pnl_mode_profit_share_mode(threshold);
          } else if (isLong && !isTakeProfit) {
            return context.text
                .trade_failure_open_long_order_stop_loss_limit_with_pnl_mode_profit_share_mode(threshold);
          } else {
            return context.text
                .trade_failure_open_short_order_stop_loss_limit_with_pnl_mode_profit_share_mode(threshold);
          }
        } else {
          if (isLong && isTakeProfit) {
            return context.text
                .trade_failure_exists_long_order_take_profit_limit_with_pnl_mode_profit_share_mode(threshold);
          } else if (!isLong && isTakeProfit) {
            return context.text
                .trade_failure_exists_short_order_take_profit_limit_with_pnl_mode_profit_share_mode(threshold);
          } else if (isLong && !isTakeProfit) {
            return context.text
                .trade_failure_exists_long_order_stop_loss_limit_with_pnl_mode_profit_share_mode(threshold);
          } else {
            return context.text
                .trade_failure_exists_short_order_stop_loss_limit_with_pnl_mode_profit_share_mode(threshold);
          }
        }

      case FeeMode.flat:
      case FeeMode.zero:
        if (isOpening) {
          if (isLong && isTakeProfit) {
            return context.text.trade_failure_open_long_order_take_profit_limit_with_pnl_mode_flat_fee_mode;
          } else if (!isLong && isTakeProfit) {
            return context.text.trade_failure_open_short_order_take_profit_limit_with_pnl_mode_flat_fee_mode;
          } else if (isLong && !isTakeProfit) {
            return context.text.trade_failure_open_long_order_stop_loss_limit_with_pnl_mode_flat_fee_mode;
          } else {
            return context.text.trade_failure_open_short_order_stop_loss_limit_with_pnl_mode_flat_fee_mode;
          }
        } else {
          if (isLong && isTakeProfit) {
            return context.text.trade_failure_exists_long_order_take_profit_limit_with_pnl_mode_flat_fee_mode;
          } else if (!isLong && isTakeProfit) {
            return context.text.trade_failure_exists_short_order_take_profit_limit_with_pnl_mode_flat_fee_mode;
          } else if (isLong && !isTakeProfit) {
            return context.text.trade_failure_exists_long_order_stop_loss_limit_with_pnl_mode_flat_fee_mode;
          } else {
            return context.text.trade_failure_exists_short_order_stop_loss_limit_with_pnl_mode_flat_fee_mode;
          }
        }
    }
  }

  /// 获取价格模式错误信息
  String _getPriceErrorMessage(BuildContext context) {
    final isLong = OrderWayUtils.isLong(orderWay);
    final isTakeProfit = type == TradeType.takeProfit;
    final isOpening = orderPosition == OrderPosition.opening;

    // 根据不同的组合获取对应的国际化文案
    switch (feeMode) {
      case FeeMode.profitShare:
        if (isOpening) {
          if (isLong && isTakeProfit) {
            return context.text.trade_failure_open_long_order_take_profit_limit_with_price_mode_profit_share_mode;
          } else if (!isLong && isTakeProfit) {
            return context.text.trade_failure_open_short_order_take_profit_limit_with_price_mode_profit_share_mode;
          } else if (isLong && !isTakeProfit) {
            return context.text.trade_failure_open_long_order_stop_loss_limit_with_price_mode_profit_share_mode;
          } else {
            return context.text.trade_failure_open_short_order_stop_loss_limit_with_price_mode_profit_share_mode;
          }
        } else {
          if (isLong && isTakeProfit) {
            return context.text.trade_failure_exists_long_order_take_profit_limit_with_price_mode_profit_share_mode;
          } else if (!isLong && isTakeProfit) {
            return context.text.trade_failure_exists_short_order_take_profit_limit_with_price_mode_profit_share_mode;
          } else if (isLong && !isTakeProfit) {
            return context.text.trade_failure_exists_long_order_stop_loss_limit_with_price_mode_profit_share_mode;
          } else {
            return context.text.trade_failure_exists_short_order_stop_loss_limit_with_price_mode_profit_share_mode;
          }
        }

      case FeeMode.flat:
      case FeeMode.zero:
        if (isOpening) {
          if (isLong && isTakeProfit) {
            return context.text.trade_failure_open_long_order_take_profit_limit_with_price_mode_flat_fee_mode;
          } else if (!isLong && isTakeProfit) {
            return context.text.trade_failure_open_short_order_take_profit_limit_with_price_mode_flat_fee_mode;
          } else if (isLong && !isTakeProfit) {
            return context.text.trade_failure_open_long_order_stop_loss_limit_with_price_mode_flat_fee_mode;
          } else {
            return context.text.trade_failure_open_short_order_stop_loss_limit_with_price_mode_flat_fee_mode;
          }
        } else {
          if (isLong && isTakeProfit) {
            return context.text.trade_failure_exists_long_order_take_profit_limit_with_price_mode_flat_fee_mode;
          } else if (!isLong && isTakeProfit) {
            return context.text.trade_failure_exists_short_order_take_profit_limit_with_price_mode_flat_fee_mode;
          } else if (isLong && !isTakeProfit) {
            return context.text.trade_failure_exists_long_order_stop_loss_limit_with_price_mode_flat_fee_mode;
          } else {
            return context.text.trade_failure_exists_short_order_stop_loss_limit_with_price_mode_flat_fee_mode;
          }
        }
    }
  }
}

/// 校验结果类
@freezed
abstract class TpSlValidationResult with _$TpSlValidationResult {
  const factory TpSlValidationResult({
    required bool isValid,
    String? errorMessage,
    String? threshold,
  }) = _TpSlValidationResult;
}

/// 便捷的工厂方法类
class TpSlValidatorFactory {
  TpSlValidatorFactory._();

  /// 开仓做多止盈校验器
  static TpSlValidator openLongTakeProfit({
    required TpSlType inputMode,
    required FeeMode feeMode,
  }) {
    return TpSlValidator(
      orderWay: OrderWay.openLong,
      type: TradeType.takeProfit,
      tpslType: inputMode,
      feeMode: feeMode,
      orderPosition: OrderPosition.opening,
    );
  }

  /// 开仓做空止盈校验器
  static TpSlValidator openShortTakeProfit({
    required TpSlType inputMode,
    required FeeMode feeMode,
  }) {
    return TpSlValidator(
      orderWay: OrderWay.openShort,
      type: TradeType.takeProfit,
      tpslType: inputMode,
      feeMode: feeMode,
      orderPosition: OrderPosition.opening,
    );
  }

  /// 开仓做多止损校验器
  static TpSlValidator openLongStopLoss({
    required TpSlType inputMode,
    required FeeMode feeMode,
  }) {
    return TpSlValidator(
      orderWay: OrderWay.openLong,
      type: TradeType.stopLoss,
      tpslType: inputMode,
      feeMode: feeMode,
      orderPosition: OrderPosition.opening,
    );
  }

  /// 开仓做空止损校验器
  static TpSlValidator openShortStopLoss({
    required TpSlType inputMode,
    required FeeMode feeMode,
  }) {
    return TpSlValidator(
      orderWay: OrderWay.openShort,
      type: TradeType.stopLoss,
      tpslType: inputMode,
      feeMode: feeMode,
      orderPosition: OrderPosition.opening,
    );
  }

  /// 仓位做多止盈校验器
  static TpSlValidator positionLongTakeProfit({
    required TpSlType inputMode,
    required FeeMode feeMode,
  }) {
    return TpSlValidator(
      orderWay: OrderWay.closeLong,
      type: TradeType.takeProfit,
      tpslType: inputMode,
      feeMode: feeMode,
      orderPosition: OrderPosition.position,
    );
  }

  /// 仓位做空止盈校验器
  static TpSlValidator positionShortTakeProfit({
    required TpSlType inputMode,
    required FeeMode feeMode,
  }) {
    return TpSlValidator(
      orderWay: OrderWay.closeShort,
      type: TradeType.takeProfit,
      tpslType: inputMode,
      feeMode: feeMode,
      orderPosition: OrderPosition.position,
    );
  }

  /// 仓位做多止损校验器
  static TpSlValidator positionLongStopLoss({
    required TpSlType inputMode,
    required FeeMode feeMode,
  }) {
    return TpSlValidator(
      orderWay: OrderWay.closeLong,
      type: TradeType.stopLoss,
      tpslType: inputMode,
      feeMode: feeMode,
      orderPosition: OrderPosition.position,
    );
  }

  /// 仓位做空止损校验器
  static TpSlValidator positionShortStopLoss({
    required TpSlType inputMode,
    required FeeMode feeMode,
  }) {
    return TpSlValidator(
      orderWay: OrderWay.closeShort,
      type: TradeType.stopLoss,
      tpslType: inputMode,
      feeMode: feeMode,
      orderPosition: OrderPosition.position,
    );
  }
}

/// 止盈止损计算工具类
class TpSlCalculationHelper {
  TpSlCalculationHelper._();

  /// 计算 保证金价值 × 杠杆倍数 × 百分比
  static String calculateMarginLeveragePercentage(String margin, String leverage, String percentage) {
    final marginLeverageProduct = NumberUtils.multiply(margin, leverage);
    return NumberUtils.multiply(marginLeverageProduct, percentage);
  }

  /// 计算价格加减百分比后的结果
  static String calculatePriceWithPercentage(String price, String percentage, bool isAdd) {
    final percentageAmount = NumberUtils.multiply(price, percentage);
    return isAdd ? NumberUtils.add(price, percentageAmount) : NumberUtils.sub(price, percentageAmount);
  }
}
