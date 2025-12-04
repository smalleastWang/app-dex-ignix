// ignore_for_file: no_leading_underscores_for_local_identifiers
import 'package:decimal/decimal.dart';

/// 全仓模式下的强平价格
/// 全仓模式下不分 多仓/空仓
class LiquidationPriceForCross {
  /// 全仓模式下的强平价格公式
  /// https://docs.google.com/document/d/1E2Qov2hJlmWIqZ_AuFH-Xg2-do1T_2ARvfDPihcJxvo/edit?pli=1&tab=t.0
  /// LiquidationPrice =
  /// (1 +
  ///    abs(
  ///      (Σ_i=0^p(Direction_i * PositionSize_i * Buffer_i) - Σ_j=0^y(UnrealizedPnL_j + Σ_k=0^n(min(Collateral_k * Price_k * LTV_k, Limit_k))) )
  ///      /
  ///      Σ_i=0^p(Direction_i * PositionSize_i)
  ///    )
  /// ) * PriceEntry_t
  /// 同交易对合并 所以需要传入相同交易对的所有参与计算的字段
  String? calculateLiquidationPrice({
    required List<String> directions, // 开仓方向，多仓 1， 空仓 -1
    required List<String> positionSizes,
    required List<String> buffers, // buffer_rate
    required List<String> unrealizedPnLs,
    required List<String> collaterals, // 保证金币种个数
    required List<String> prices, // 保证金币种价格
    required List<String> ltvs,
    required List<String> limits, // 当前交易对的开仓 limit
    required String priceEntry,
  }) {
    Decimal numeratorPart1 = Decimal.zero;
    for (int i = 0; i < directions.length; i++) {
      final direction = Decimal.parse(directions[i]);
      final size = Decimal.parse(positionSizes[i]);
      final buffer = Decimal.parse(buffers[i]);
      numeratorPart1 += direction * size * buffer;
    }

    Decimal unrealizedPnLTotal = Decimal.zero;
    for (var pnl in unrealizedPnLs) {
      unrealizedPnLTotal += Decimal.parse(pnl);
    }

    Decimal collateralSum = Decimal.zero;
    for (int i = 0; i < collaterals.length; i++) {
      final value = Decimal.parse(collaterals[i]) * Decimal.parse(prices[i]) * Decimal.parse(ltvs[i]);
      final limit = Decimal.parse(limits[i]);
      collateralSum += value < limit ? value : limit;
    }

    Decimal numerator = numeratorPart1 - (unrealizedPnLTotal + collateralSum);

    Decimal denominator = Decimal.zero;
    for (int i = 0; i < directions.length; i++) {
      denominator += Decimal.parse(directions[i]) * Decimal.parse(positionSizes[i]);
    }

    if (denominator == Decimal.zero) {
      return null;
    }

    Decimal adjustment = ((numerator / denominator).toDecimal()).abs();
    Decimal result = (Decimal.one + adjustment) * Decimal.parse(priceEntry);

    return result.toString();
  }

  LiquidationPriceForCross._();
}

/// 逐仓模式下的强平价格
/// 逐仓模式下区分 多仓/空仓
class LiquidationPriceForIsolated {
  /// 强平价 空仓
  /// https://docs.google.com/spreadsheets/d/1GUcBRrBON3IlNofVZ2sQ0M1pgy7EJB-FzVAgK0oJzY8/edit?gid=36608811#gid=36608811
  /// 推导公式：margin * margin 价格 + position size ×（1 - 平仓价格 / 持仓均价）= Buffer Rate * position size
  /// 计算公式：空仓强平价 = 持仓价格 - Buffer Rate * 持仓价格 + margin * margin 价格 * (1 - hair cut) * 持仓价格 / position size
  static String liquidationPriceForShort({
    required String entryPrice, // 持仓价格
    required String bufferRate, // buffer rate
    required String margin, // 保证金数量
    required String marginPrice, // 保证金价格
    required String hairCut, // 保证金折扣率
    required String positionSize, // 仓位大小
  }) {
    final Decimal _entryPrice = Decimal.parse(entryPrice);
    final Decimal _bufferRate = Decimal.parse(bufferRate);
    final Decimal _margin = Decimal.parse(margin);
    final Decimal _marginPrice = Decimal.parse(marginPrice);
    final Decimal _hairCut = Decimal.parse(hairCut);
    final Decimal _positionSize = Decimal.parse(positionSize);

    return (_entryPrice -
            (_bufferRate * _entryPrice) +
            ((_margin * _marginPrice * (Decimal.one - _hairCut) * _entryPrice) / _positionSize).toDecimal())
        .toString();
  }

  /// 强平价 多仓
  /// https://docs.google.com/spreadsheets/d/1GUcBRrBON3IlNofVZ2sQ0M1pgy7EJB-FzVAgK0oJzY8/edit?gid=36608811#gid=36608811
  /// 推导公式：margin * margin 价格 + position size ×（强平价格 / 持仓均价 - 1）=  Buffer Rate * position size
  /// 计算公式：多仓强平价 = 持仓价格 + Buffer Rate * 持仓价格 - margin * margin 价格 * (1 - hair cut) * 持仓价格 / position size
  static String liquidationPriceForLong({
    required String entryPrice, // 持仓价格（下单时的价格）
    required String bufferRate, // buffer rate
    required String margin, // 保证金数量
    required String marginPrice, // 保证金价格
    required String hairCut, // 保证金折扣率
    required String positionSize, // 仓位大小
  }) {
    final Decimal _entryPrice = Decimal.parse(entryPrice);
    final Decimal _bufferRate = Decimal.parse(bufferRate);
    final Decimal _margin = Decimal.parse(margin);
    final Decimal _marginPrice = Decimal.parse(marginPrice);
    final Decimal _hairCut = Decimal.parse(hairCut);
    final Decimal _positionSize = Decimal.parse(positionSize);

    return (_entryPrice +
            (_bufferRate * _entryPrice) -
            ((_margin * _marginPrice * (Decimal.one - _hairCut) * _entryPrice) / _positionSize).toDecimal())
        .toString();
  }

  LiquidationPriceForIsolated._();
}
