import 'package:iginx/core/extensions/context_ext.dart';
import 'package:iginx/domain/public/entities/home_pairs_item.dart';
import 'package:iginx/ui/common/shared/ui_size_box.dart';
import 'package:iginx/ui/common/shared/ui_text.dart';
import 'package:iginx/ui/common/utils/string_utils.dart';
import 'package:iginx/ui/common/widgets/price_text.dart';
import 'package:iginx/ui/discover/bloc/discover/discover_bloc.dart';
import 'package:iginx/ui/discover/bloc/discover/discover_state.dart';
import 'package:iginx/ui/trade/bloc/innovation/innovation_bloc.dart';
import 'package:iginx/ui/trade/bloc/innovation/innovation_event.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TradingCurveWidget extends StatefulWidget {
  const TradingCurveWidget({super.key});

  @override
  State<StatefulWidget> createState() {
    return _TradingCurveState();
  }
}

class _TradingCurveState extends State<TradingCurveWidget> {
  @override
  Widget build(BuildContext context) {
    return BlocSelector<DiscoverBloc, DiscoverState, bool>(
      selector: (state) => state.hasTradingCurve,
      builder: (context, hasTradingCurve) {
        return Visibility(
          visible: !hasTradingCurve,
          child: BlocSelector<DiscoverBloc, DiscoverState, List<HomePairsItem>>(
              selector: (state) => state.homePairs,
              builder: (context, homePairs) {
                return SizedBox(
                  height: 112.w,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      ...homePairs.asMap().entries.map(
                            (item) => _bulidCord(item.key, item.value),
                      ),
                    ],
                  ),
                );
              }),
        );
      },
    );
  }

  Widget _bulidCord(int index, HomePairsItem pair) {
    return InkWell(
      onTap: () =>
          context.read<InnovationBloc>().add(InnovationEvent.initialize(pairId: pair.pairId, context: context)),
      child: Container(
        width: 110.w,
        height: 110.w,
        padding: EdgeInsets.all(16.w),
        margin: EdgeInsets.only(right: 12.w),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(16.w)),
          border: Border.fromBorderSide(
            BorderSide(color: context.themeColors.line, width: 1.w),
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                UiText.text(
                  pair.baseToken ?? "",
                  context.colorScheme.onPrimary,
                  10.sp,
                  fontWeight: FontWeight.w500,
                ),
                UiSizeBox.gapHorizontal(4.w),
                UiText.text(
                  pair.change24H.formattedOfPercent,
                  pair.change24H.formattedOfPercent.startsWith("-")
                      ? context.colorScheme.error
                      : pair.change24H.formattedOfPercent.startsWith("+")
                          ? context.colorScheme.primary
                          : context.colorScheme.onPrimary,
                  10.sp,
                  fontWeight: FontWeight.w500,
                ),
              ],
            ),
            PriceText(
              pair.pairId,
              pair.lastPrice,
              fontSize: 12.sp,
              fontWeight: FontWeight.w600,
              priceMode: PriceMode.price,
              color: context.colorScheme.onPrimary,
            ),
            SizedBox(
              width: 79.w,
              height: 38.w,
              child: LineChart(
                mainData(pair, pair.change24H.toDouble < 0),
              ),
            ),
          ],
        ),
      ),
    );
  }

  LineChartData mainData(HomePairsItem pair, bool isDown) {
    final processor = ChartDataProcessor(pair.chartPoints);

    return LineChartData(
      gridData: FlGridData(show: false),
      borderData: FlBorderData(show: false),
      titlesData: FlTitlesData(show: false),
      lineTouchData: LineTouchData(enabled: false),
      minX: 0,
      maxX: ((pair.chartPoints?.length ?? 1) - 1).toDouble(),
      minY: processor.minValue,
      maxY: processor.maxValue,
      lineBarsData: [
        LineChartBarData(
          color: isDown ? context.themeColors.priceDown : context.themeColors.priceUp,
          spots: pair.chartPoints
                  ?.asMap()
                  .entries
                  .map((item) => FlSpot(item.key.toDouble(), item.value.toDouble))
                  .toList() ??
              [],
          isCurved: false,
          barWidth: 1,
          isStrokeCapRound: true,
          dotData: const FlDotData(show: false),
          belowBarData: BarAreaData(
            show: true,
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              stops: [0, 1],
              colors: (isDown
                      ? [
                          context.themeColors.priceDown.withValues(alpha: 0.2),
                          context.themeColors.priceDown.withValues(alpha: 0),
                        ]
                      : [
                          context.themeColors.priceUp.withValues(alpha: 0.2),
                          context.themeColors.priceUp.withValues(alpha: 0),
                        ])
                  .map((color) => color)
                  .toList(),
            ),
          ),
        )
      ],
    );
  }
}

class ChartDataProcessor {
  final List<String>? dataPoints;

  ChartDataProcessor(this.dataPoints);

  // 获取有效的数字列表
  List<double> get numericValues {
    if (dataPoints == null) return [];
    return dataPoints!.map((point) => double.tryParse(point)).whereType<double>().toList();
  }

  // 获取最小值
  double? get minValue {
    final values = numericValues;
    return values.isEmpty ? null : values.reduce((a, b) => a < b ? a : b);
  }

  // 获取最大值
  double? get maxValue {
    final values = numericValues;
    return values.isEmpty ? null : values.reduce((a, b) => a > b ? a : b);
  }

  // 获取图表Y轴范围
  ({double minY, double maxY}) calculateYAxisRange({double marginPercent = 0.05, double minRange = 1.0}) {
    final minVal = minValue;
    final maxVal = maxValue;

    if (minVal == null || maxVal == null) {
      return (minY: 0.0, maxY: minRange);
    }

    double range = maxVal - minVal;
    double margin = range * marginPercent;

    double minY = minVal - margin;
    double maxY = maxVal + margin;

    // 如果范围太小，居中扩展
    if (range < minRange) {
      double center = (minVal + maxVal) / 2;
      minY = center - minRange / 2;
      maxY = center + minRange / 2;
    }

    return (minY: minY, maxY: maxY);
  }
}
