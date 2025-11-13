import 'package:iginx/core/extensions/string_ext.dart';
import 'package:iginx/core/utils/fee_mode_utils.dart';
import 'package:iginx/core/utils/number_utils.dart';
import 'package:iginx/core/utils/order_way_utils.dart';
import 'package:iginx/domain/user/entities/position_item.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'unrealized_pnl.freezed.dart';

@freezed
abstract class UnrealizedPnlResult with _$UnrealizedPnlResult {
  static const empty = UnrealizedPnlResult(
    pnlWithPBefore: "--",
    roiWithPBefore: "--",
    pnlWithPClose: "--",
    roiWithPClose: "--",
  );

  const factory UnrealizedPnlResult({
    required String pnlWithPBefore,
    required String roiWithPBefore,
    required String pnlWithPClose,
    required String roiWithPClose,
  }) = _UnrealizedPnlResult;
}

/// 计算未实现盈亏只区分 多仓/空仓，不区分 全仓/逐仓
/// https://www.notion.so/SurfV2-2025-02-13-19925ba7e79580fda769d51038aea339
class UnrealizedPnl {
  UnrealizedPnl._();

  static UnrealizedPnlResult calculateUnrealizedPnl({
    required FeeMode feeMode,
    required String entryPrice,
    required String indexPrice,
    required String collateralOfU,
    required String positionSize,
    required FeeConfig feeConfig,
    required OrderWay orderWay,
  }) {
    if (entryPrice.isNullOrEmpty() ||
        NumberUtils.isZero(entryPrice) ||
        indexPrice.isNullOrEmpty() ||
        NumberUtils.isZero(indexPrice) ||
        collateralOfU.isNullOrEmpty() ||
        NumberUtils.isZero(collateralOfU) ||
        positionSize.isNullOrEmpty() ||
        NumberUtils.isZero(positionSize)) {
      return UnrealizedPnlResult.empty;
    }

    if (FeeModeUtils.isProfitShare(feeMode)) {
      return _calculateProfitSharePnl(
        entryPrice: entryPrice,
        indexPrice: indexPrice,
        collateralOfU: collateralOfU,
        positionSize: positionSize,
        feeConfig: feeConfig,
        orderWay: orderWay,
      );
    } else if (FeeModeUtils.isFlat(feeMode)) {
      return _calculateFlatPnl(
        entryPrice: entryPrice,
        indexPrice: indexPrice,
        collateralOfU: collateralOfU,
        positionSizeOfU: positionSize,
        feeConfig: feeConfig,
        orderWay: orderWay,
      );
    } else {
      return UnrealizedPnlResult.empty;
    }
  }

  // https://docs.google.com/spreadsheets/d/1GUcBRrBON3IlNofVZ2sQ0M1pgy7EJB-FzVAgK0oJzY8/edit?gid=89575057#gid=89575057
  // 参考文档中的 Profit Share PnL 计算公式
  static UnrealizedPnlResult _calculateProfitSharePnl({
    required String entryPrice,
    required String indexPrice,
    required String collateralOfU,
    required String positionSize,
    required FeeConfig feeConfig,
    required OrderWay orderWay,
  }) {
    if (indexPrice.isNullOrEmpty()) return UnrealizedPnlResult.empty;

    if (OrderWayUtils.isLong(orderWay)) {
      final isProfit = NumberUtils.compareStringNumbers(indexPrice, entryPrice) == CompareResult.greater;
      final pnlWithPClose = _calculatePnlLong(
        entryPrice: entryPrice,
        indexPrice: isProfit
            ? _calculatePClose(
                entryPrice: entryPrice,
                indexPrice: indexPrice,
                pnlBaseRate: feeConfig.pnlBaseRate.ifNullOrEmpty("0"),
                rateMultiplier: feeConfig.rateMulti.ifNullOrEmpty("0"),
                rateExponent: feeConfig.rateExp.ifNullOrEmpty("0"),
                positionMultiplier: feeConfig.posMulti.ifNullOrEmpty("0"),
                positionSize: positionSize,
              )
            : indexPrice,
        positionSize: positionSize,
      );
      final roiWithPClose = calculateROI(pnl: pnlWithPClose, collateralPrice: collateralOfU);

      final pnlWithPBefore = _calculatePnlLong(
        entryPrice: entryPrice,
        indexPrice: indexPrice,
        positionSize: positionSize,
      );
      final roiWithPBefore = calculateROI(pnl: pnlWithPBefore, collateralPrice: collateralOfU);

      return UnrealizedPnlResult(
        pnlWithPBefore: pnlWithPBefore,
        roiWithPBefore: roiWithPBefore,
        pnlWithPClose: pnlWithPClose,
        roiWithPClose: roiWithPClose,
      );
    } else if (OrderWayUtils.isShort(orderWay)) {
      final isProfit = NumberUtils.compareStringNumbers(indexPrice, entryPrice) == CompareResult.less;
      final pnlWithPClose = _calculatePnlShort(
        entryPrice: entryPrice,
        indexPrice: isProfit
            ? _calculatePClose(
                entryPrice: entryPrice,
                indexPrice: indexPrice,
                pnlBaseRate: feeConfig.pnlBaseRate.ifNullOrEmpty("0"),
                rateMultiplier: feeConfig.rateMulti.ifNullOrEmpty("0"),
                rateExponent: feeConfig.rateExp.ifNullOrEmpty("0"),
                positionMultiplier: feeConfig.posMulti.ifNullOrEmpty("0"),
                positionSize: positionSize,
              )
            : indexPrice,
        positionSize: positionSize,
      );
      final roiWithPClose = calculateROI(pnl: pnlWithPClose, collateralPrice: collateralOfU);

      final pnlWithPBefore = _calculatePnlShort(
        entryPrice: entryPrice,
        indexPrice: indexPrice,
        positionSize: positionSize,
      );
      final roiWithPBefore = calculateROI(pnl: pnlWithPBefore, collateralPrice: collateralOfU);

      return UnrealizedPnlResult(
        pnlWithPBefore: pnlWithPBefore,
        roiWithPBefore: roiWithPBefore,
        pnlWithPClose: pnlWithPClose,
        roiWithPClose: roiWithPClose,
      );
    } else {
      return UnrealizedPnlResult.empty;
    }
  }

  static String _calculatePClose({
    required String entryPrice, //  持仓均价
    required String indexPrice, //  市场价格
    required String pnlBaseRate, // PNL Base Rate
    required String rateMultiplier, // Rate Multiplier
    required String rateExponent, // Rate Exponent
    required String positionMultiplier, // Position Multiplier
    required String positionSize, // Position Size
  }) {
    // final priceDiffRatio = (indexPrice / entryPrice - 1).abs();
    final priceDiffRatio = NumberUtils.abs(NumberUtils.sub(NumberUtils.divide(indexPrice, entryPrice), "1"));

    // final denominator = (1 + 1 / pow(priceDiffRatio * rateMulti, rateExp)) + positionSize / (1000000 * priceDiffRatio * posMulti);
    final denominator = NumberUtils.add(
      NumberUtils.add(
        "1",
        NumberUtils.divide(
          "1",
          NumberUtils.pow(
            NumberUtils.multiply(priceDiffRatio, rateMultiplier),
            rateExponent,
          ),
        ),
      ),
      NumberUtils.divide(
        positionSize,
        NumberUtils.multiply(
          NumberUtils.multiply("1000000", priceDiffRatio),
          positionMultiplier,
        ),
      ),
    );

    // return entryPrice + (1 - pnlBaseRate) * (indexPrice - entryPrice) / denominator;
    return NumberUtils.add(
      entryPrice,
      NumberUtils.divide(
        NumberUtils.multiply(
          NumberUtils.sub("1", pnlBaseRate),
          NumberUtils.sub(indexPrice, entryPrice),
        ),
        denominator,
      ),
    );
  }

  static String _calculatePnlLong({
    required String entryPrice, // 持仓均价
    required String indexPrice, // 当前最新价格 或 平仓价格
    required String positionSize, // PositionSize
  }) {
    // return (indexPrice / entryPrice - 1) * positionSize;
    return NumberUtils.multiply(
      NumberUtils.sub(
        NumberUtils.divide(indexPrice, entryPrice),
        "1",
      ),
      positionSize,
    );
  }

  static String _calculatePnlShort({
    required String entryPrice, // 持仓均价
    required String indexPrice, // 当前最新价格 或 平仓价格
    required String positionSize, // PositionSize
  }) {
    // return (1 - indexPrice / entryPrice) * positionSize;
    return NumberUtils.multiply(
      NumberUtils.sub(
        "1",
        NumberUtils.divide(indexPrice, entryPrice),
      ),
      positionSize,
    );
  }

  static UnrealizedPnlResult _calculateFlatPnl({
    required String entryPrice,
    required String indexPrice,
    required String collateralOfU,
    required String positionSizeOfU,
    required FeeConfig feeConfig,
    required OrderWay orderWay,
  }) {
    if (OrderWayUtils.isLong(orderWay)) {
      final pnl = _calculatePnlLong(entryPrice: entryPrice, indexPrice: indexPrice, positionSize: positionSizeOfU);
      final roi = calculateROI(pnl: pnl, collateralPrice: collateralOfU);

      return UnrealizedPnlResult(
        pnlWithPBefore: pnl,
        roiWithPBefore: roi,
        pnlWithPClose: pnl,
        roiWithPClose: roi,
      );
    } else if (OrderWayUtils.isShort(orderWay)) {
      final pnl = _calculatePnlShort(entryPrice: entryPrice, indexPrice: indexPrice, positionSize: positionSizeOfU);
      final roi = calculateROI(pnl: pnl, collateralPrice: collateralOfU);

      return UnrealizedPnlResult(
        pnlWithPBefore: pnl,
        roiWithPBefore: roi,
        pnlWithPClose: pnl,
        roiWithPClose: roi,
      );
    } else {
      return UnrealizedPnlResult.empty;
    }
  }

  /// ROI = (PnL / 保证金价值) * 100
  static String calculateROI({
    required String pnl, // 未实现盈亏
    required String collateralPrice, // 保证金币种价值
  }) {
    if (pnl.isNullOrEmpty() ||
        NumberUtils.isZero(pnl) ||
        collateralPrice.isNullOrEmpty() ||
        NumberUtils.isZero(collateralPrice)) {
      return "0";
    }

    return NumberUtils.multiply(NumberUtils.divide(pnl, collateralPrice), "100");
  }
}
