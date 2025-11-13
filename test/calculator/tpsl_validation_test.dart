import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:iginx/calculator/tpsl.dart';
import 'package:iginx/core/utils/fee_mode_utils.dart';
import 'package:iginx/core/utils/tpsl_type_utils.dart';
import 'package:iginx/core/surf_app.dart';

/// TPSL 校验器集成测试
///
/// 使用真实的 BuildContext 来测试完整的校验流程
/// 测试数据：BTC，价格 100000
void main() {
  group('TPSL 校验器集成测试', () {
    // 测试常量
    const String btcPrice = '100000'; // BTC价格
    const String margin = '1000'; // 保证金
    const String leverage = '10'; // 杠杆倍数

    // 预期阈值计算
    // 保证金 × 杠杆 × 0.1% = 1000 × 10 × 0.001 = 10
    const String expectedTakeProfitThreshold = '10';
    // 保证金 × 杠杆 × 0.2% = 1000 × 10 × 0.002 = 20
    const String expectedStopLossThreshold = '20';

    testWidgets('PNL 模式 - Profit Share - 所有场景测试', (WidgetTester tester) async {
      await tester.pumpWidget(const SurfApp());
      await tester.pump();

      final context = tester.element(find.byType(MaterialApp));

      group('开仓时测试', () {
        test('做多止盈 - 应大于 ${expectedTakeProfitThreshold}', () {
          final validator = TpSlValidatorFactory.openLongTakeProfit(
            inputMode: TpSlType.pnl,
            feeMode: FeeMode.profitShare,
          );

          // 测试通过情况：输入15 > 10（阈值）
          final validResult = validator.validate(
            context: context,
            inputValue: '15',
            margin: margin,
            leverage: leverage,
          );
          expect(validResult.isValid, true);
          expect(validResult.threshold, expectedTakeProfitThreshold);

          // 测试失败情况：输入5 < 10（阈值）
          final invalidResult = validator.validate(
            context: context,
            inputValue: '5',
            margin: margin,
            leverage: leverage,
          );
          expect(invalidResult.isValid, false);
          expect(invalidResult.threshold, expectedTakeProfitThreshold);
        });

        test('做空止盈 - 应大于 ${expectedTakeProfitThreshold}', () {
          final validator = TpSlValidatorFactory.openShortTakeProfit(
            inputMode: TpSlType.pnl,
            feeMode: FeeMode.profitShare,
          );

          // 测试通过情况
          final validResult = validator.validate(
            context: context,
            inputValue: '15',
            margin: margin,
            leverage: leverage,
          );
          expect(validResult.isValid, true);
          expect(validResult.threshold, expectedTakeProfitThreshold);

          // 测试失败情况
          final invalidResult = validator.validate(
            context: context,
            inputValue: '5',
            margin: margin,
            leverage: leverage,
          );
          expect(invalidResult.isValid, false);
        });

        test('做多止损 - 应大于 ${expectedStopLossThreshold}', () {
          final validator = TpSlValidatorFactory.openLongStopLoss(
            inputMode: TpSlType.pnl,
            feeMode: FeeMode.profitShare,
          );

          // 测试通过情况：输入25 > 20（阈值）
          final validResult = validator.validate(
            context: context,
            inputValue: '25',
            margin: margin,
            leverage: leverage,
          );
          expect(validResult.isValid, true);
          expect(validResult.threshold, expectedStopLossThreshold);

          // 测试失败情况：输入15 < 20（阈值）
          final invalidResult = validator.validate(
            context: context,
            inputValue: '15',
            margin: margin,
            leverage: leverage,
          );
          expect(invalidResult.isValid, false);
          expect(invalidResult.threshold, expectedStopLossThreshold);
        });

        test('做空止损 - 应大于 ${expectedStopLossThreshold}', () {
          final validator = TpSlValidatorFactory.openShortStopLoss(
            inputMode: TpSlType.pnl,
            feeMode: FeeMode.profitShare,
          );

          // 测试通过情况
          final validResult = validator.validate(
            context: context,
            inputValue: '25',
            margin: margin,
            leverage: leverage,
          );
          expect(validResult.isValid, true);
          expect(validResult.threshold, expectedStopLossThreshold);

          // 测试失败情况
          final invalidResult = validator.validate(
            context: context,
            inputValue: '15',
            margin: margin,
            leverage: leverage,
          );
          expect(invalidResult.isValid, false);
        });
      });

      group('仓位上测试', () {
        test('做多止盈 - 应大于 ${expectedTakeProfitThreshold}', () {
          final validator = TpSlValidatorFactory.positionLongTakeProfit(
            inputMode: TpSlType.pnl,
            feeMode: FeeMode.profitShare,
          );

          // 测试通过情况
          final validResult = validator.validate(
            context: context,
            inputValue: '15',
            margin: margin,
            leverage: leverage,
          );
          expect(validResult.isValid, true);
          expect(validResult.threshold, expectedTakeProfitThreshold);

          // 测试失败情况
          final invalidResult = validator.validate(
            context: context,
            inputValue: '5',
            margin: margin,
            leverage: leverage,
          );
          expect(invalidResult.isValid, false);
        });

        test('做空止盈 - 应大于 ${expectedTakeProfitThreshold}', () {
          final validator = TpSlValidatorFactory.positionShortTakeProfit(
            inputMode: TpSlType.pnl,
            feeMode: FeeMode.profitShare,
          );

          // 测试通过情况
          final validResult = validator.validate(
            context: context,
            inputValue: '15',
            margin: margin,
            leverage: leverage,
          );
          expect(validResult.isValid, true);

          // 测试失败情况
          final invalidResult = validator.validate(
            context: context,
            inputValue: '5',
            margin: margin,
            leverage: leverage,
          );
          expect(invalidResult.isValid, false);
        });

        test('做多止损 - 应大于 ${expectedStopLossThreshold}', () {
          final validator = TpSlValidatorFactory.positionLongStopLoss(
            inputMode: TpSlType.pnl,
            feeMode: FeeMode.profitShare,
          );

          // 测试通过情况
          final validResult = validator.validate(
            context: context,
            inputValue: '25',
            margin: margin,
            leverage: leverage,
          );
          expect(validResult.isValid, true);
          expect(validResult.threshold, expectedStopLossThreshold);

          // 测试失败情况
          final invalidResult = validator.validate(
            context: context,
            inputValue: '15',
            margin: margin,
            leverage: leverage,
          );
          expect(invalidResult.isValid, false);
        });

        test('做空止损 - 应大于 ${expectedStopLossThreshold}', () {
          final validator = TpSlValidatorFactory.positionShortStopLoss(
            inputMode: TpSlType.pnl,
            feeMode: FeeMode.profitShare,
          );

          // 测试通过情况
          final validResult = validator.validate(
            context: context,
            inputValue: '25',
            margin: margin,
            leverage: leverage,
          );
          expect(validResult.isValid, true);

          // 测试失败情况
          final invalidResult = validator.validate(
            context: context,
            inputValue: '15',
            margin: margin,
            leverage: leverage,
          );
          expect(invalidResult.isValid, false);
        });
      });
    });

    testWidgets('PNL 模式 - Flat Fee - 所有场景测试', (WidgetTester tester) async {
      await tester.pumpWidget(const SurfApp());
      await tester.pump();

      final context = tester.element(find.byType(MaterialApp));

      group('所有情况应大于0', () {
        final testCases = [
          ('开仓做多止盈', TpSlValidatorFactory.openLongTakeProfit(inputMode: TpSlType.pnl, feeMode: FeeMode.flat)),
          ('开仓做空止盈', TpSlValidatorFactory.openShortTakeProfit(inputMode: TpSlType.pnl, feeMode: FeeMode.flat)),
          ('开仓做多止损', TpSlValidatorFactory.openLongStopLoss(inputMode: TpSlType.pnl, feeMode: FeeMode.flat)),
          ('开仓做空止损', TpSlValidatorFactory.openShortStopLoss(inputMode: TpSlType.pnl, feeMode: FeeMode.flat)),
          ('仓位做多止盈', TpSlValidatorFactory.positionLongTakeProfit(inputMode: TpSlType.pnl, feeMode: FeeMode.flat)),
          ('仓位做空止盈', TpSlValidatorFactory.positionShortTakeProfit(inputMode: TpSlType.pnl, feeMode: FeeMode.flat)),
          ('仓位做多止损', TpSlValidatorFactory.positionLongStopLoss(inputMode: TpSlType.pnl, feeMode: FeeMode.flat)),
          ('仓位做空止损', TpSlValidatorFactory.positionShortStopLoss(inputMode: TpSlType.pnl, feeMode: FeeMode.flat)),
        ];

        for (final (name, validator) in testCases) {
          test('$name - 应大于0', () {
            // 测试通过情况：输入1 > 0
            final validResult = validator.validate(
              context: context,
              inputValue: '1',
              margin: margin,
              leverage: leverage,
            );
            expect(validResult.isValid, true, reason: '$name 输入1应该通过');
            expect(validResult.threshold, '0', reason: '$name 阈值应为0');

            // 测试边界情况：输入0.1 > 0
            final boundaryResult = validator.validate(
              context: context,
              inputValue: '0.1',
              margin: margin,
              leverage: leverage,
            );
            expect(boundaryResult.isValid, true, reason: '$name 输入0.1应该通过');

            // 测试失败情况：输入-1 < 0
            final invalidResult = validator.validate(
              context: context,
              inputValue: '-1',
              margin: margin,
              leverage: leverage,
            );
            expect(invalidResult.isValid, false, reason: '$name 输入-1应该失败');

            // 测试边界失败情况：输入0 = 0 (不大于)
            final zeroResult = validator.validate(
              context: context,
              inputValue: '0',
              margin: margin,
              leverage: leverage,
            );
            expect(zeroResult.isValid, false, reason: '$name 输入0应该失败');
          });
        }
      });
    });

    testWidgets('Price 模式 - Flat Fee - 开仓时测试', (WidgetTester tester) async {
      await tester.pumpWidget(const SurfApp());
      await tester.pump();

      final context = tester.element(find.byType(MaterialApp));

      test('做多止盈 - 应高于订单价格', () {
        final validator = TpSlValidatorFactory.openLongTakeProfit(
          inputMode: TpSlType.price,
          feeMode: FeeMode.flat,
        );

        // 测试通过情况：输入100100 > 100000（订单价格）
        final validResult = validator.validate(
          context: context,
          inputValue: '100100',
          price: btcPrice,
        );
        expect(validResult.isValid, true);

        // 测试失败情况：输入99900 < 100000（订单价格）
        final invalidResult = validator.validate(
          context: context,
          inputValue: '99900',
          price: btcPrice,
        );
        expect(invalidResult.isValid, false);

        // 测试边界情况：输入100000 = 100000（订单价格）
        final equalResult = validator.validate(
          context: context,
          inputValue: btcPrice,
          price: btcPrice,
        );
        expect(equalResult.isValid, false); // 应该大于，不是等于
      });

      test('做空止盈 - 应低于订单价格', () {
        final validator = TpSlValidatorFactory.openShortTakeProfit(
          inputMode: TpSlType.price,
          feeMode: FeeMode.flat,
        );

        // 测试通过情况：输入99900 < 100000（订单价格）
        final validResult = validator.validate(
          context: context,
          inputValue: '99900',
          price: btcPrice,
        );
        expect(validResult.isValid, true);

        // 测试失败情况：输入100100 > 100000（订单价格）
        final invalidResult = validator.validate(
          context: context,
          inputValue: '100100',
          price: btcPrice,
        );
        expect(invalidResult.isValid, false);
      });

      test('做多止损 - 应低于订单价格', () {
        final validator = TpSlValidatorFactory.openLongStopLoss(
          inputMode: TpSlType.price,
          feeMode: FeeMode.flat,
        );

        // 测试通过情况：输入99900 < 100000（订单价格）
        final validResult = validator.validate(
          context: context,
          inputValue: '99900',
          price: btcPrice,
        );
        expect(validResult.isValid, true);

        // 测试失败情况：输入100100 > 100000（订单价格）
        final invalidResult = validator.validate(
          context: context,
          inputValue: '100100',
          price: btcPrice,
        );
        expect(invalidResult.isValid, false);
      });

      test('做空止损 - 应高于订单价格', () {
        final validator = TpSlValidatorFactory.openShortStopLoss(
          inputMode: TpSlType.price,
          feeMode: FeeMode.flat,
        );

        // 测试通过情况：输入100100 > 100000（订单价格）
        final validResult = validator.validate(
          context: context,
          inputValue: '100100',
          price: btcPrice,
        );
        expect(validResult.isValid, true);

        // 测试失败情况：输入99900 < 100000（订单价格）
        final invalidResult = validator.validate(
          context: context,
          inputValue: '99900',
          price: btcPrice,
        );
        expect(invalidResult.isValid, false);
      });
    });

    testWidgets('Price 模式 - Flat Fee - 仓位上测试', (WidgetTester tester) async {
      await tester.pumpWidget(const SurfApp());
      await tester.pump();

      final context = tester.element(find.byType(MaterialApp));

      test('做多止盈 - 应高于当前价格', () {
        final validator = TpSlValidatorFactory.positionLongTakeProfit(
          inputMode: TpSlType.price,
          feeMode: FeeMode.flat,
        );

        // 测试通过情况：输入100100 > 100000（当前价格）
        final validResult = validator.validate(
          context: context,
          inputValue: '100100',
          price: btcPrice,
        );
        expect(validResult.isValid, true);

        // 测试失败情况：输入99900 < 100000（当前价格）
        final invalidResult = validator.validate(
          context: context,
          inputValue: '99900',
          price: btcPrice,
        );
        expect(invalidResult.isValid, false);
      });

      test('做空止盈 - 应低于当前价格', () {
        final validator = TpSlValidatorFactory.positionShortTakeProfit(
          inputMode: TpSlType.price,
          feeMode: FeeMode.flat,
        );

        // 测试通过情况：输入99900 < 100000（当前价格）
        final validResult = validator.validate(
          context: context,
          inputValue: '99900',
          price: btcPrice,
        );
        expect(validResult.isValid, true);

        // 测试失败情况：输入100100 > 100000（当前价格）
        final invalidResult = validator.validate(
          context: context,
          inputValue: '100100',
          price: btcPrice,
        );
        expect(invalidResult.isValid, false);
      });

      test('做多止损 - 应低于当前价格', () {
        final validator = TpSlValidatorFactory.positionLongStopLoss(
          inputMode: TpSlType.price,
          feeMode: FeeMode.flat,
        );

        // 测试通过情况：输入99900 < 100000（当前价格）
        final validResult = validator.validate(
          context: context,
          inputValue: '99900',
          price: btcPrice,
        );
        expect(validResult.isValid, true);

        // 测试失败情况：输入100100 > 100000（当前价格）
        final invalidResult = validator.validate(
          context: context,
          inputValue: '100100',
          price: btcPrice,
        );
        expect(invalidResult.isValid, false);
      });

      test('做空止损 - 应高于当前价格', () {
        final validator = TpSlValidatorFactory.positionShortStopLoss(
          inputMode: TpSlType.price,
          feeMode: FeeMode.flat,
        );

        // 测试通过情况：输入100100 > 100000（当前价格）
        final validResult = validator.validate(
          context: context,
          inputValue: '100100',
          price: btcPrice,
        );
        expect(validResult.isValid, true);

        // 测试失败情况：输入99900 < 100000（当前价格）
        final invalidResult = validator.validate(
          context: context,
          inputValue: '99900',
          price: btcPrice,
        );
        expect(invalidResult.isValid, false);
      });
    });

    testWidgets('Price 模式 - Profit Share - 开仓时测试', (WidgetTester tester) async {
      await tester.pumpWidget(const SurfApp());
      await tester.pump();

      final context = tester.element(find.byType(MaterialApp));

      test('做多止盈 - 应高于订单价格的0.1%', () {
        final validator = TpSlValidatorFactory.openLongTakeProfit(
          inputMode: TpSlType.price,
          feeMode: FeeMode.profitShare,
        );

        // 预期阈值：100000 + (100000 × 0.001) = 100100
        // 测试通过情况：输入100200 > 100100
        final validResult = validator.validate(
          context: context,
          inputValue: '100200',
          price: btcPrice,
        );
        expect(validResult.isValid, true);
        expect(validResult.threshold, '100100');

        // 测试失败情况：输入100050 < 100100
        final invalidResult = validator.validate(
          context: context,
          inputValue: '100050',
          price: btcPrice,
        );
        expect(invalidResult.isValid, false);
      });

      test('做空止盈 - 应低于订单价格的0.1%', () {
        final validator = TpSlValidatorFactory.openShortTakeProfit(
          inputMode: TpSlType.price,
          feeMode: FeeMode.profitShare,
        );

        // 预期阈值：100000 - (100000 × 0.001) = 99900
        // 测试通过情况：输入99800 < 99900
        final validResult = validator.validate(
          context: context,
          inputValue: '99800',
          price: btcPrice,
        );
        expect(validResult.isValid, true);
        expect(validResult.threshold, '99900');

        // 测试失败情况：输入99950 > 99900
        final invalidResult = validator.validate(
          context: context,
          inputValue: '99950',
          price: btcPrice,
        );
        expect(invalidResult.isValid, false);
      });

      test('做多止损 - 应低于订单价格的0.2%', () {
        final validator = TpSlValidatorFactory.openLongStopLoss(
          inputMode: TpSlType.price,
          feeMode: FeeMode.profitShare,
        );

        // 预期阈值：100000 - (100000 × 0.002) = 99800
        // 测试通过情况：输入99700 < 99800
        final validResult = validator.validate(
          context: context,
          inputValue: '99700',
          price: btcPrice,
        );
        expect(validResult.isValid, true);
        expect(validResult.threshold, '99800');

        // 测试失败情况：输入99850 > 99800
        final invalidResult = validator.validate(
          context: context,
          inputValue: '99850',
          price: btcPrice,
        );
        expect(invalidResult.isValid, false);
      });

      test('做空止损 - 应高于订单价格的0.2%', () {
        final validator = TpSlValidatorFactory.openShortStopLoss(
          inputMode: TpSlType.price,
          feeMode: FeeMode.profitShare,
        );

        // 预期阈值：100000 + (100000 × 0.002) = 100200
        // 测试通过情况：输入100300 > 100200
        final validResult = validator.validate(
          context: context,
          inputValue: '100300',
          price: btcPrice,
        );
        expect(validResult.isValid, true);
        expect(validResult.threshold, '100200');

        // 测试失败情况：输入100150 < 100200
        final invalidResult = validator.validate(
          context: context,
          inputValue: '100150',
          price: btcPrice,
        );
        expect(invalidResult.isValid, false);
      });
    });

    testWidgets('Price 模式 - Profit Share - 仓位上测试', (WidgetTester tester) async {
      await tester.pumpWidget(const SurfApp());
      await tester.pump();

      final context = tester.element(find.byType(MaterialApp));

      test('做多止盈 - 应高于当前价格的0.1%', () {
        final validator = TpSlValidatorFactory.positionLongTakeProfit(
          inputMode: TpSlType.price,
          feeMode: FeeMode.profitShare,
        );

        // 预期阈值：100000 + (100000 × 0.001) = 100100
        // 测试通过情况：输入100200 > 100100
        final validResult = validator.validate(
          context: context,
          inputValue: '100200',
          price: btcPrice,
        );
        expect(validResult.isValid, true);
        expect(validResult.threshold, '100100');

        // 测试失败情况：输入100050 < 100100
        final invalidResult = validator.validate(
          context: context,
          inputValue: '100050',
          price: btcPrice,
        );
        expect(invalidResult.isValid, false);
      });

      test('做空止盈 - 应低于当前价格的0.1%', () {
        final validator = TpSlValidatorFactory.positionShortTakeProfit(
          inputMode: TpSlType.price,
          feeMode: FeeMode.profitShare,
        );

        // 预期阈值：100000 - (100000 × 0.001) = 99900
        // 测试通过情况：输入99800 < 99900
        final validResult = validator.validate(
          context: context,
          inputValue: '99800',
          price: btcPrice,
        );
        expect(validResult.isValid, true);
        expect(validResult.threshold, '99900');

        // 测试失败情况：输入99950 > 99900
        final invalidResult = validator.validate(
          context: context,
          inputValue: '99950',
          price: btcPrice,
        );
        expect(invalidResult.isValid, false);
      });

      test('做多止损 - 应低于当前价格（无百分比偏移）', () {
        final validator = TpSlValidatorFactory.positionLongStopLoss(
          inputMode: TpSlType.price,
          feeMode: FeeMode.profitShare,
        );

        // 直接比较当前价格，无百分比偏移
        // 测试通过情况：输入99900 < 100000
        final validResult = validator.validate(
          context: context,
          inputValue: '99900',
          price: btcPrice,
        );
        expect(validResult.isValid, true);
        expect(validResult.threshold, null); // 无阈值偏移

        // 测试失败情况：输入100100 > 100000
        final invalidResult = validator.validate(
          context: context,
          inputValue: '100100',
          price: btcPrice,
        );
        expect(invalidResult.isValid, false);
      });

      test('做空止损 - 应高于当前价格（无百分比偏移）', () {
        final validator = TpSlValidatorFactory.positionShortStopLoss(
          inputMode: TpSlType.price,
          feeMode: FeeMode.profitShare,
        );

        // 直接比较当前价格，无百分比偏移
        // 测试通过情况：输入100100 > 100000
        final validResult = validator.validate(
          context: context,
          inputValue: '100100',
          price: btcPrice,
        );
        expect(validResult.isValid, true);
        expect(validResult.threshold, null); // 无阈值偏移

        // 测试失败情况：输入99900 < 100000
        final invalidResult = validator.validate(
          context: context,
          inputValue: '99900',
          price: btcPrice,
        );
        expect(invalidResult.isValid, false);
      });
    });

    testWidgets('错误处理测试', (WidgetTester tester) async {
      await tester.pumpWidget(const SurfApp());
      await tester.pump();

      final context = tester.element(find.byType(MaterialApp));

      test('PNL模式缺少必需参数', () {
        final validator = TpSlValidatorFactory.openLongTakeProfit(
          inputMode: TpSlType.pnl,
          feeMode: FeeMode.profitShare,
        );

        // 缺少margin参数
        final result1 = validator.validate(
          context: context,
          inputValue: '10',
          leverage: leverage,
        );
        expect(result1.isValid, false);
        expect(result1.errorMessage, 'PNL模式需要提供保证金和杠杆参数');

        // 缺少leverage参数
        final result2 = validator.validate(
          context: context,
          inputValue: '10',
          margin: margin,
        );
        expect(result2.isValid, false);
        expect(result2.errorMessage, 'PNL模式需要提供保证金和杠杆参数');
      });

      test('Price模式缺少必需参数', () {
        final validator = TpSlValidatorFactory.openLongTakeProfit(
          inputMode: TpSlType.price,
          feeMode: FeeMode.flat,
        );

        // 缺少price参数
        final result = validator.validate(
          context: context,
          inputValue: '100100',
        );
        expect(result.isValid, false);
        expect(result.errorMessage, '价格模式需要提供参考价格');
      });
    });
  });
}
