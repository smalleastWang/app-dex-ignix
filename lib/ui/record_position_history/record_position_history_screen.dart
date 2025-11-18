import 'package:ignix/core/constants.dart';
import 'package:ignix/core/di/injection_locator.dart';
import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/core/extensions/image_ext.dart';
import 'package:ignix/core/extensions/string_ext.dart';
import 'package:ignix/core/utils/number_utils.dart';
import 'package:ignix/core/utils/order_way_utils.dart';
import 'package:ignix/core/utils/position_history_type_utils.dart';
import 'package:ignix/core/utils/position_type_utils.dart';
import 'package:ignix/core/utils/time_utils.dart';
import 'package:ignix/domain/user/entities/position_history_item.dart';
import 'package:ignix/generated/colors.gen.dart';
import 'package:ignix/ui/common/shared/ui_size_box.dart';
import 'package:ignix/ui/common/widgets/empty_data_widget.dart';
import 'package:ignix/ui/common/widgets/price_text.dart';
import 'package:ignix/ui/record_position_history/bloc/position_history_bloc.dart';
import 'package:ignix/ui/record_position_history/bloc/position_history_event.dart';
import 'package:ignix/ui/record_position_history/bloc/position_history_state.dart';
import 'package:ignix/ui/record_position_history/popup/popup_position_history_realized_pnl.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RecordPositionHistoryScreen extends StatefulWidget {
  const RecordPositionHistoryScreen({super.key});

  @override
  State<StatefulWidget> createState() => _RecordPositionHistoryScreenState();
}

class _RecordPositionHistoryScreenState extends State<RecordPositionHistoryScreen> {
  // 为每个列表项存储 GlobalKey 的 Map
  final Map<String, GlobalKey> _keysRealizedPnl = {};

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<PositionHistoryBloc>()..add(const PositionHistoryEvent.loadInitial()),
      child: BlocBuilder<PositionHistoryBloc, PositionHistoryState>(
        builder: (context, state) {
          if (state.isLoading && state.items.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.items.isEmpty && state.errorMessage == null) {
            return EmptyDataWidget();
          }

          if (state.errorMessage != null && state.items.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: () => context.read<PositionHistoryBloc>().add(const PositionHistoryEvent.refresh()),
                    child: Text(context.text.trade_retry),
                  ),
                ],
              ),
            );
          }

          return Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: RefreshIndicator(
              onRefresh: () async {
                context.read<PositionHistoryBloc>().add(const PositionHistoryEvent.refresh());
              },
              child: NotificationListener<ScrollNotification>(
                onNotification: (scrollInfo) {
                  if (scrollInfo is ScrollEndNotification) {
                    final metrics = scrollInfo.metrics;
                    if (metrics.pixels >= metrics.maxScrollExtent * 0.9) {
                      context.read<PositionHistoryBloc>().add(const PositionHistoryEvent.loadMore());
                    }
                  }
                  return false;
                },
                child: ListView.separated(
                  padding: EdgeInsets.symmetric(vertical: 14.w),
                  separatorBuilder: (context, index) {
                    return Padding(
                      padding: EdgeInsets.only(top: 12.w, bottom: 12.w),
                      child: Divider(color: context.themeColors.divider, height: 0.5.w),
                    );
                  },
                  itemCount: state.items.length + (state.isLoadingMore ? 1 : 0),
                  itemBuilder: (context, index) {
                    if (index >= state.items.length) {
                      return Center(
                        child: Padding(
                          padding: EdgeInsets.symmetric(vertical: 16.w),
                          child: CircularProgressIndicator(),
                        ),
                      );
                    }
                    return _buildPositionHistoryItem(state.items[index]);
                  },
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildPositionHistoryItem(PositionHistoryItem item) {
    // 为每个 item 创建唯一的 GlobalKey
    final keyItem = '${item.id}_${item.createdAt}';
    if (!_keysRealizedPnl.containsKey(keyItem)) {
      _keysRealizedPnl[keyItem] = GlobalKey();
    }
    final keyRealizedPnl = _keysRealizedPnl[keyItem]!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            "${item.symbol}/${CoinCodeConstants.usdt_name}".toText2(context.ts.labelValue.sp12.w600.style),
            UiSizeBox.gapHorizontal(4.w),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.w),
              decoration: BoxDecoration(
                color: OrderWayUtils.isLongByType(item.side) ? context.themeColors.main : context.themeColors.red,
                borderRadius: BorderRadius.circular(4.w),
              ),
              alignment: Alignment.center,
              child: "${NumberUtils.round(item.leverage.ifNullOrEmpty("0"), precision: 1)}x".toText(
                ColorName.white,
                10.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
            UiSizeBox.gapHorizontal(4.w),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.w),
              decoration: BoxDecoration(
                color: context.themeColors.btnBgCancel,
                borderRadius: BorderRadius.circular(4.w),
              ),
              alignment: Alignment.center,
              child: PositionTypeUtils.getTextForType(context, PositionTypeUtils.convert(item.marginType)).toText(
                context.colorScheme.onSecondary,
                10.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
            Spacer(),
            context.text.trade_position_history_status.toText2(context.ts.label.sp10.w500.style),
            PositionHistoryTypeUtils.getTextForType(context, PositionHistoryTypeUtils.convert(item.status)).toText(
              PositionHistoryTypeUtils.isLiquidation(PositionHistoryTypeUtils.convert(item.status))
                  ? context.themeColors.yellow
                  : PositionHistoryTypeUtils.isOpen(PositionHistoryTypeUtils.convert(item.status))
                      ? context.themeColors.main
                      : context.themeColors.red,
              10.sp,
              fontWeight: FontWeight.w600,
            ),
          ],
        ),
        UiSizeBox.gapVertical(8.w),
        Table(
          columnWidths: const {
            0: FlexColumnWidth(3),
            1: FlexColumnWidth(3),
            2: FlexColumnWidth(3),
          },
          children: [
            TableRow(
              children: [
                context.text.position_history_realized_pnl
                    .toText2(context.ts.label.sp10.w500.style, textAlign: TextAlign.start),
                context.text.position_history_avg_enter_price
                    .toText2(context.ts.label.sp10.w500.style, textAlign: TextAlign.end),
                context.text.position_history_max_open_interest
                    .toText2(context.ts.label.sp10.w500.style, textAlign: TextAlign.end),
              ],
            ),
            TableRow(
              children: [
                Padding(
                  padding: EdgeInsets.only(top: 4.w),
                  child: InkWell(
                    key: keyRealizedPnl,
                    child: NumberUtils.isZero(item.realizePnlUsd)
                        ? "--".toText(
                            NumberUtils.isZero(item.realizePnlUsd)
                                ? context.themeColors.labelValue
                                : NumberUtils.isGreaterOrEqualToZero(item.realizePnlUsd)
                                    ? context.themeColors.main
                                    : context.themeColors.red,
                            12.sp,
                            fontWeight: FontWeight.w600,
                            textAlign: TextAlign.start,
                          )
                        : PriceText(
                            item.makerCoin,
                            item.realizePnlUsd,
                            priceMode: PriceMode.price,
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w600,
                            color: NumberUtils.isZero(item.realizePnlUsd)
                                ? context.themeColors.labelValue
                                : NumberUtils.isGreaterOrEqualToZero(item.realizePnlUsd)
                                    ? context.themeColors.main
                                    : context.themeColors.red,
                            needDollarSymbol: true,
                            textAlign: TextAlign.start,
                            enableUnderline: true,
                          ),
                    onTap: () {
                      PopupPositionHistoryRealizedPnl.show(context, keyRealizedPnl, item);
                    },
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(top: 4.w),
                  child: PriceText(
                    item.pairId,
                    item.entryPrice,
                    priceMode: PriceMode.price,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w600,
                    color: context.themeColors.labelValue,
                    enablePrecisionOptimization: true,
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(top: 4.w),
                  child: NumberUtils.formatThousandSeparator(item.openMaxSize.ifNullOrEmpty("--"), symbol: "\$").toText(
                    context.themeColors.labelValue,
                    12.sp,
                    fontWeight: FontWeight.w600,
                    textAlign: TextAlign.end,
                  ),
                ),
              ],
            ),
            TableRow(
              children: [
                Padding(
                  padding: EdgeInsets.only(top: 7.w),
                  child: context.text.position_history_realized_roi
                      .toText2(context.ts.label.sp10.w500.style, textAlign: TextAlign.start),
                ),
                Padding(
                  padding: EdgeInsets.only(top: 7.w),
                  child: context.text.position_history_avg_close_price
                      .toText2(context.ts.label.sp10.w500.style, textAlign: TextAlign.end),
                ),
                Padding(
                  padding: EdgeInsets.only(top: 7.w),
                  child: context.text.position_history_close_volume
                      .toText2(context.ts.label.sp10.w500.style, textAlign: TextAlign.end),
                ),
              ],
            ),
            TableRow(
              children: [
                Padding(
                  padding: EdgeInsets.only(top: 5.w),
                  child: Builder(builder: (context) {
                    final roe = NumberUtils.multiply((item.roe?.ifNullOrZero("0"))!, "100");
                    final isZero = NumberUtils.isZero(roe);
                    final isGreaterThanZero = NumberUtils.isGreaterThanZero(roe);
                    return "${isGreaterThanZero ? "+" : ""}${NumberUtils.formatFixed(roe)}%".toText(
                      isZero
                          ? context.themeColors.labelValue
                          : isGreaterThanZero
                              ? context.themeColors.main
                              : context.themeColors.red,
                      12.sp,
                      fontWeight: FontWeight.w600,
                      textAlign: TextAlign.start,
                    );
                  }),
                ),
                Padding(
                  padding: EdgeInsets.only(top: 5.w),
                  child: PriceText(
                    item.pairId,
                    item.exitPrice,
                    color: context.themeColors.labelValue,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w600,
                    priceMode: PriceMode.price,
                    enablePrecisionOptimization: true,
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(top: 5.w),
                  child: NumberUtils.formatThousandSeparator(item.closedSize.ifNullOrEmpty("--"), symbol: "\$").toText(
                    context.themeColors.labelValue,
                    12.sp,
                    fontWeight: FontWeight.w600,
                    textAlign: TextAlign.end,
                  ),
                ),
              ],
            ),
          ],
        ),
        UiSizeBox.gapVertical(16.w),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            context.text.position_history_open_time.toText2(context.ts.label.sp10.w500.style),
            TimeUtils.formatTimestamp(item.createdAt).toText2(context.ts.label.sp10.w500.style),
          ],
        ),
        UiSizeBox.gapVertical(12.w),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            context.text.position_history_close_time.toText2(context.ts.label.sp10.w500.style),
            TimeUtils.formatTimestamp(item.closedAt).toText2(context.ts.label.sp10.w500.style),
          ],
        ),
      ],
    );
  }
}
