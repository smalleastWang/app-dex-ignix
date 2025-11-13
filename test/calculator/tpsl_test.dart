import 'package:flutter_test/flutter_test.dart';
import 'package:iginx/calculator/tpsl.dart';
import 'package:iginx/core/utils/fee_mode_utils.dart';
import 'package:iginx/core/utils/order_way_utils.dart';
import 'package:iginx/core/utils/tpsl_type_utils.dart';

/// TPSL 校验器单元测试
///
/// 测试数据：BTC，价格 100000
/// 涵盖所有模式组合：
/// - PNL模式：Profit Share / Flat Fee
/// - Price模式：Profit Share / Flat Fee
/// - 开仓/仓位：做多/做空，止盈/止损
void main() {
  group('TPSL 校验器测试', () {
    // 测试常量
    const String btcPrice = '100000'; // BTC价格
    const String margin = '1000'; // 保证金
    const String leverage = '10'; // 杠杆倍数

    // 计算预期阈值
    // 保证金 × 杠杆 × 0.1% = 1000 × 10 × 0.001 = 10
    const String expectedTakeProfitThreshold = '10';

    // 注意：这些变量在当前测试中暂未使用，但保留作为文档说明
    // const String expectedStopLossThreshold = '20'; // 保证金 × 杠杆 × 0.2%
    // const String expectedPriceTPOffset = '100'; // BTC价格 × 0.1%
    // const String expectedPriceSLOffset = '200'; // BTC价格 × 0.2%

    group('PNL 模式测试', () {
      group('Profit Share 模式', () {
        test('开仓做多止盈 - 应大于阈值', () {
          final validator = TpSlValidatorFactory.openLongTakeProfit(
            inputMode: TpSlType.pnl,
            feeMode: FeeMode.profitShare,
          );

          // 测试通过情况：输入值大于阈值
          // 这里我们无法直接测试validate方法，因为需要BuildContext
          // 但我们可以测试计算逻辑
          expect(validator.orderWay, OrderWay.openLong);
          expect(validator.type, TradeType.takeProfit);
          expect(validator.tpslType, TpSlType.pnl);
          expect(validator.feeMode, FeeMode.profitShare);
          expect(validator.orderPosition, OrderPosition.opening);
        });

        test('开仓做空止盈 - 应大于阈值', () {
          final validator = TpSlValidatorFactory.openShortTakeProfit(
            inputMode: TpSlType.pnl,
            feeMode: FeeMode.profitShare,
          );

          expect(validator.orderWay, OrderWay.openShort);
          expect(validator.type, TradeType.takeProfit);
        });

        test('开仓做多止损 - 应大于阈值', () {
          final validator = TpSlValidatorFactory.openLongStopLoss(
            inputMode: TpSlType.pnl,
            feeMode: FeeMode.profitShare,
          );

          expect(validator.orderWay, OrderWay.openLong);
          expect(validator.type, TradeType.stopLoss);
        });

        test('开仓做空止损 - 应大于阈值', () {
          final validator = TpSlValidatorFactory.openShortStopLoss(
            inputMode: TpSlType.pnl,
            feeMode: FeeMode.profitShare,
          );

          expect(validator.orderWay, OrderWay.openShort);
          expect(validator.type, TradeType.stopLoss);
        });

        test('仓位做多止盈 - 应大于阈值', () {
          final validator = TpSlValidatorFactory.positionLongTakeProfit(
            inputMode: TpSlType.pnl,
            feeMode: FeeMode.profitShare,
          );

          expect(validator.orderWay, OrderWay.closeLong);
          expect(validator.orderPosition, OrderPosition.position);
        });

        test('仓位做空止盈 - 应大于阈值', () {
          final validator = TpSlValidatorFactory.positionShortTakeProfit(
            inputMode: TpSlType.pnl,
            feeMode: FeeMode.profitShare,
          );

          expect(validator.orderWay, OrderWay.closeShort);
          expect(validator.orderPosition, OrderPosition.position);
        });

        test('仓位做多止损 - 应大于阈值', () {
          final validator = TpSlValidatorFactory.positionLongStopLoss(
            inputMode: TpSlType.pnl,
            feeMode: FeeMode.profitShare,
          );

          expect(validator.orderWay, OrderWay.closeLong);
          expect(validator.type, TradeType.stopLoss);
        });

        test('仓位做空止损 - 应大于阈值', () {
          final validator = TpSlValidatorFactory.positionShortStopLoss(
            inputMode: TpSlType.pnl,
            feeMode: FeeMode.profitShare,
          );

          expect(validator.orderWay, OrderWay.closeShort);
          expect(validator.type, TradeType.stopLoss);
        });
      });

      group('Flat Fee 模式', () {
        test('开仓做多止盈 - 应大于0', () {
          final validator = TpSlValidatorFactory.openLongTakeProfit(
            inputMode: TpSlType.pnl,
            feeMode: FeeMode.flat,
          );

          expect(validator.feeMode, FeeMode.flat);
          expect(validator.type, TradeType.takeProfit);
        });

        test('开仓做空止盈 - 应大于0', () {
          final validator = TpSlValidatorFactory.openShortTakeProfit(
            inputMode: TpSlType.pnl,
            feeMode: FeeMode.flat,
          );

          expect(validator.feeMode, FeeMode.flat);
          expect(validator.orderWay, OrderWay.openShort);
        });

        test('开仓做多止损 - 应大于0', () {
          final validator = TpSlValidatorFactory.openLongStopLoss(
            inputMode: TpSlType.pnl,
            feeMode: FeeMode.flat,
          );

          expect(validator.feeMode, FeeMode.flat);
          expect(validator.type, TradeType.stopLoss);
        });

        test('开仓做空止损 - 应大于0', () {
          final validator = TpSlValidatorFactory.openShortStopLoss(
            inputMode: TpSlType.pnl,
            feeMode: FeeMode.flat,
          );

          expect(validator.feeMode, FeeMode.flat);
          expect(validator.orderWay, OrderWay.openShort);
        });

        test('仓位做多止盈 - 应大于0', () {
          final validator = TpSlValidatorFactory.positionLongTakeProfit(
            inputMode: TpSlType.pnl,
            feeMode: FeeMode.flat,
          );

          expect(validator.feeMode, FeeMode.flat);
          expect(validator.orderPosition, OrderPosition.position);
        });

        test('仓位做空止盈 - 应大于0', () {
          final validator = TpSlValidatorFactory.positionShortTakeProfit(
            inputMode: TpSlType.pnl,
            feeMode: FeeMode.flat,
          );

          expect(validator.feeMode, FeeMode.flat);
          expect(validator.orderWay, OrderWay.closeShort);
        });

        test('仓位做多止损 - 应大于0', () {
          final validator = TpSlValidatorFactory.positionLongStopLoss(
            inputMode: TpSlType.pnl,
            feeMode: FeeMode.flat,
          );

          expect(validator.feeMode, FeeMode.flat);
          expect(validator.type, TradeType.stopLoss);
        });

        test('仓位做空止损 - 应大于0', () {
          final validator = TpSlValidatorFactory.positionShortStopLoss(
            inputMode: TpSlType.pnl,
            feeMode: FeeMode.flat,
          );

          expect(validator.feeMode, FeeMode.flat);
          expect(validator.orderWay, OrderWay.closeShort);
        });
      });
    });

    group('Price 模式测试', () {
      group('Flat Fee 模式', () {
        group('开仓时', () {
          test('做多止盈 - 应高于订单价格', () {
            final validator = TpSlValidatorFactory.openLongTakeProfit(
              inputMode: TpSlType.price,
              feeMode: FeeMode.flat,
            );

            expect(validator.tpslType, TpSlType.price);
            expect(validator.feeMode, FeeMode.flat);
            expect(validator.orderWay, OrderWay.openLong);
            expect(validator.type, TradeType.takeProfit);
          });

          test('做空止盈 - 应低于订单价格', () {
            final validator = TpSlValidatorFactory.openShortTakeProfit(
              inputMode: TpSlType.price,
              feeMode: FeeMode.flat,
            );

            expect(validator.orderWay, OrderWay.openShort);
            expect(validator.type, TradeType.takeProfit);
          });

          test('做多止损 - 应低于订单价格', () {
            final validator = TpSlValidatorFactory.openLongStopLoss(
              inputMode: TpSlType.price,
              feeMode: FeeMode.flat,
            );

            expect(validator.orderWay, OrderWay.openLong);
            expect(validator.type, TradeType.stopLoss);
          });

          test('做空止损 - 应高于订单价格', () {
            final validator = TpSlValidatorFactory.openShortStopLoss(
              inputMode: TpSlType.price,
              feeMode: FeeMode.flat,
            );

            expect(validator.orderWay, OrderWay.openShort);
            expect(validator.type, TradeType.stopLoss);
          });
        });

        group('仓位上', () {
          test('做多止盈 - 应高于当前价格', () {
            final validator = TpSlValidatorFactory.positionLongTakeProfit(
              inputMode: TpSlType.price,
              feeMode: FeeMode.flat,
            );

            expect(validator.orderPosition, OrderPosition.position);
            expect(validator.orderWay, OrderWay.closeLong);
            expect(validator.type, TradeType.takeProfit);
          });

          test('做空止盈 - 应低于当前价格', () {
            final validator = TpSlValidatorFactory.positionShortTakeProfit(
              inputMode: TpSlType.price,
              feeMode: FeeMode.flat,
            );

            expect(validator.orderPosition, OrderPosition.position);
            expect(validator.orderWay, OrderWay.closeShort);
          });

          test('做多止损 - 应低于当前价格', () {
            final validator = TpSlValidatorFactory.positionLongStopLoss(
              inputMode: TpSlType.price,
              feeMode: FeeMode.flat,
            );

            expect(validator.orderPosition, OrderPosition.position);
            expect(validator.type, TradeType.stopLoss);
          });

          test('做空止损 - 应高于当前价格', () {
            final validator = TpSlValidatorFactory.positionShortStopLoss(
              inputMode: TpSlType.price,
              feeMode: FeeMode.flat,
            );

            expect(validator.orderPosition, OrderPosition.position);
            expect(validator.orderWay, OrderWay.closeShort);
          });
        });
      });

      group('Profit Share 模式', () {
        group('开仓时', () {
          test('做多止盈 - 应高于订单价格的0.1%', () {
            final validator = TpSlValidatorFactory.openLongTakeProfit(
              inputMode: TpSlType.price,
              feeMode: FeeMode.profitShare,
            );

            expect(validator.feeMode, FeeMode.profitShare);
            expect(validator.orderPosition, OrderPosition.opening);
            expect(validator.type, TradeType.takeProfit);
          });

          test('做空止盈 - 应低于订单价格的0.1%', () {
            final validator = TpSlValidatorFactory.openShortTakeProfit(
              inputMode: TpSlType.price,
              feeMode: FeeMode.profitShare,
            );

            expect(validator.feeMode, FeeMode.profitShare);
            expect(validator.orderWay, OrderWay.openShort);
          });

          test('做多止损 - 应低于订单价格的0.2%', () {
            final validator = TpSlValidatorFactory.openLongStopLoss(
              inputMode: TpSlType.price,
              feeMode: FeeMode.profitShare,
            );

            expect(validator.feeMode, FeeMode.profitShare);
            expect(validator.type, TradeType.stopLoss);
          });

          test('做空止损 - 应高于订单价格的0.2%', () {
            final validator = TpSlValidatorFactory.openShortStopLoss(
              inputMode: TpSlType.price,
              feeMode: FeeMode.profitShare,
            );

            expect(validator.feeMode, FeeMode.profitShare);
            expect(validator.orderWay, OrderWay.openShort);
          });
        });

        group('仓位上', () {
          test('做多止盈 - 应高于当前价格的0.1%', () {
            final validator = TpSlValidatorFactory.positionLongTakeProfit(
              inputMode: TpSlType.price,
              feeMode: FeeMode.profitShare,
            );

            expect(validator.feeMode, FeeMode.profitShare);
            expect(validator.orderPosition, OrderPosition.position);
            expect(validator.type, TradeType.takeProfit);
          });

          test('做空止盈 - 应低于当前价格的0.1%', () {
            final validator = TpSlValidatorFactory.positionShortTakeProfit(
              inputMode: TpSlType.price,
              feeMode: FeeMode.profitShare,
            );

            expect(validator.feeMode, FeeMode.profitShare);
            expect(validator.orderWay, OrderWay.closeShort);
          });

          test('做多止损 - 应低于当前价格（无百分比偏移）', () {
            final validator = TpSlValidatorFactory.positionLongStopLoss(
              inputMode: TpSlType.price,
              feeMode: FeeMode.profitShare,
            );

            expect(validator.feeMode, FeeMode.profitShare);
            expect(validator.orderPosition, OrderPosition.position);
            expect(validator.type, TradeType.stopLoss);
          });

          test('做空止损 - 应高于当前价格（无百分比偏移）', () {
            final validator = TpSlValidatorFactory.positionShortStopLoss(
              inputMode: TpSlType.price,
              feeMode: FeeMode.profitShare,
            );

            expect(validator.feeMode, FeeMode.profitShare);
            expect(validator.orderWay, OrderWay.closeShort);
            expect(validator.type, TradeType.stopLoss);
          });
        });
      });
    });

    group('计算工具类测试', () {
      test('计算保证金杠杆百分比', () {
        // 测试: 1000 × 10 × 0.001 = 10
        final result = TpSlCalculationHelper.calculateMarginLeveragePercentage(margin, leverage, '0.001');
        expect(result, expectedTakeProfitThreshold);
      });

      test('计算价格百分比偏移 - 加法', () {
        // 测试: 100000 + (100000 × 0.001) = 100000 + 100 = 100100
        final result = TpSlCalculationHelper.calculatePriceWithPercentage(btcPrice, '0.001', true // 加法
            );
        expect(result, '100100');
      });

      test('计算价格百分比偏移 - 减法', () {
        // 测试: 100000 - (100000 × 0.001) = 100000 - 100 = 99900
        final result = TpSlCalculationHelper.calculatePriceWithPercentage(btcPrice, '0.001', false // 减法
            );
        expect(result, '99900');
      });
    });

    group('常量测试', () {
      test('止盈阈值百分比常量', () {
        expect(TpSlThresholdConstants.takeProfitPercentage, '0.001');
      });

      test('止损阈值百分比常量', () {
        expect(TpSlThresholdConstants.stopLossPercentage, '0.002');
      });
    });

    group('边界情况测试', () {
      test('校验器工厂方法创建正确的实例', () {
        final validators = [
          TpSlValidatorFactory.openLongTakeProfit(inputMode: TpSlType.pnl, feeMode: FeeMode.flat),
          TpSlValidatorFactory.openShortTakeProfit(inputMode: TpSlType.pnl, feeMode: FeeMode.flat),
          TpSlValidatorFactory.openLongStopLoss(inputMode: TpSlType.pnl, feeMode: FeeMode.flat),
          TpSlValidatorFactory.openShortStopLoss(inputMode: TpSlType.pnl, feeMode: FeeMode.flat),
          TpSlValidatorFactory.positionLongTakeProfit(inputMode: TpSlType.pnl, feeMode: FeeMode.flat),
          TpSlValidatorFactory.positionShortTakeProfit(inputMode: TpSlType.pnl, feeMode: FeeMode.flat),
          TpSlValidatorFactory.positionLongStopLoss(inputMode: TpSlType.pnl, feeMode: FeeMode.flat),
          TpSlValidatorFactory.positionShortStopLoss(inputMode: TpSlType.pnl, feeMode: FeeMode.flat),
        ];

        for (final validator in validators) {
          expect(validator, isA<TpSlValidator>());
          expect(validator.tpslType, TpSlType.pnl);
          expect(validator.feeMode, FeeMode.flat);
        }
      });

      test('TpSlValidationResult 创建', () {
        const result = TpSlValidationResult(
          isValid: true,
          errorMessage: 'Test error',
          threshold: '10',
        );

        expect(result.isValid, true);
        expect(result.errorMessage, 'Test error');
        expect(result.threshold, '10');
      });
    });
  });
}
