import 'package:ignix/calculator/unrealized_pnl.dart';
import 'package:ignix/core/constants.dart';
import 'package:ignix/core/di/injection_locator.dart';
import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/core/extensions/image_ext.dart';
import 'package:ignix/core/extensions/string_ext.dart';
import 'package:ignix/core/utils/fee_mode_utils.dart';
import 'package:ignix/core/utils/number_utils.dart';
import 'package:ignix/core/utils/order_way_utils.dart';
import 'package:ignix/core/utils/position_type_utils.dart';
import 'package:ignix/core/utils/time_utils.dart';
import 'package:ignix/domain/user/entities/trade_history_item.dart';
import 'package:ignix/generated/assets.gen.dart';
import 'package:ignix/generated/colors.gen.dart';
import 'package:ignix/ui/common/shared/ui_size_box.dart';
import 'package:ignix/ui/common/widgets/empty_data_widget.dart';
import 'package:ignix/ui/common/widgets/price_text.dart';
import 'package:ignix/ui/recorde_trade_history/bloc/trade_history_bloc.dart';
import 'package:ignix/ui/recorde_trade_history/bloc/trade_history_event.dart';
import 'package:ignix/ui/recorde_trade_history/bloc/trade_history_state.dart';
import 'package:ignix/ui/settings/bloc/account_bloc.dart';
import 'package:ignix/ui/trade/bottomsheet/share_position/share_position_bottom_sheet.dart';
import 'package:ignix/ui/trade/dialog/roi_calculator_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RecordeTradeHistoryScreen extends StatefulWidget {
  const RecordeTradeHistoryScreen({super.key});

  @override
  State<StatefulWidget> createState() => _RecordeTradeHistoryScreenState();
}

class _RecordeTradeHistoryScreenState extends State<RecordeTradeHistoryScreen> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<TradeHistoryBloc>()..add(const TradeHistoryEvent.loadInitial()),
      child: BlocBuilder<TradeHistoryBloc, TradeHistoryState>(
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
                    onPressed: () => context.read<TradeHistoryBloc>().add(const TradeHistoryEvent.refresh()),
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
                context.read<TradeHistoryBloc>().add(const TradeHistoryEvent.refresh());
              },
              child: NotificationListener<ScrollNotification>(
                onNotification: (scrollInfo) {
                  if (scrollInfo is ScrollEndNotification) {
                    final metrics = scrollInfo.metrics;
                    if (metrics.pixels >= metrics.maxScrollExtent * 0.9) {
                      context.read<TradeHistoryBloc>().add(const TradeHistoryEvent.loadMore());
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
                    return _buildTradeHistoryItem(state.items[index]);
                  },
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildTradeHistoryItem(TradeHistoryItem item) {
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
                color: OrderWayUtils.isLongByType(item.orderWay) ? context.themeColors.main : context.themeColors.red,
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
            TimeUtils.formatTimestamp(item.createdAt).toText(ColorName.ff929292, 10.sp, fontWeight: FontWeight.w500),
            UiSizeBox.gapHorizontal(4.w),
            InkWell(
              child: Assets.images_icons_ic_share.svg(
                width: 20.w,
                height: 20.w,
                colorFilter: ColorFilter.mode(context.themeColors.icon, BlendMode.srcIn),
              ),
              onTap: () {
                SharePositionBottomSheet.show(
                  context: context,
                  username: context.read<AccountBloc>().state.accountInfo.userName!,
                  mode: SharePositionMode.executedPrice,
                  pairId: item.pairId!,
                  pairLogo: item.pairLogo!,
                  coinCode: item.coinCode!,
                  coinLogo: item.coinLogo!,
                  symbol: item.symbol!,
                  coinName: CoinCodeConstants.usdt_name,
                  leverage: item.leverage!,
                  orderWay: item.orderWay!,
                  indexPrice: item.donePrice!,
                  entryPrice: item.entryPrice!,
                  roi: UnrealizedPnl.calculateROI(
                    pnl: item.donePnl!,
                    collateralPrice: item.doneVolUsd!,
                  ),
                );
              },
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
                context.text.trade_history_realized_pnl
                    .toText2(context.ts.label.sp10.w500.style, textAlign: TextAlign.start),
                context.text.trade_history_state.toText2(context.ts.label.sp10.w500.style, textAlign: TextAlign.end),
                context.text.trade_history_size.toText2(context.ts.label.sp10.w500.style, textAlign: TextAlign.end),
              ],
            ),
            TableRow(
              children: [
                Padding(
                  padding: EdgeInsets.only(top: 4.w),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      (item.makerCoinLogo ?? "").toImage(width: 16.w, height: 16.w, fit: BoxFit.cover, isCircle: true),
                      UiSizeBox.gapHorizontal(4.w),
                      NumberUtils.isZero(item.donePnl)
                          ? "--".toText(
                              NumberUtils.isZero(item.donePnl)
                                  ? context.themeColors.labelValue
                                  : NumberUtils.isGreaterOrEqualToZero(item.donePnl)
                                      ? context.themeColors.main
                                      : context.themeColors.red,
                              12.sp,
                              fontWeight: FontWeight.w600,
                            )
                          : PriceText(
                              item.coinCode,
                              item.donePnl,
                              priceMode: PriceMode.price,
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w600,
                              color: NumberUtils.isZero(item.donePnl)
                                  ? context.themeColors.labelValue
                                  : NumberUtils.isGreaterOrEqualToZero(item.donePnl)
                                      ? context.themeColors.main
                                      : context.themeColors.red,
                            ),
                      if (FeeModeUtils.isProfitShare(FeeModeUtils.convert(item.feeMode)) &&
                          NumberUtils.isGreaterThanZero(item.donePnl)) ...[
                        UiSizeBox.gapHorizontal(4.w),
                        InkWell(
                          child: Assets.images_icons_ic_trade_warning.svg(
                            width: 16.w,
                            height: 16.w,
                            colorFilter: ColorFilter.mode(context.themeColors.icon, BlendMode.srcIn),
                          ),
                          onTap: () {
                            if (item.coinName.isNullOrEmpty() || item.symbol.isNullOrEmpty()) {
                              return;
                            }

                            RoiCalculatorDialog.show(context, coinName: item.coinName!, symbolName: item.symbol!);
                          },
                        ),
                      ]
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(top: 4.w),
                  child: context.text.trade_history_executed.toText(
                    context.themeColors.labelValue,
                    12.sp,
                    fontWeight: FontWeight.w600,
                    textAlign: TextAlign.end,
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(top: 4.w),
                  child: NumberUtils.formatThousandSeparator(item.doneSize.ifNullOrEmpty("--"), symbol: "\$").toText(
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
                  child: context.text.trade_history_type
                      .toText2(context.ts.label.sp10.w500.style, textAlign: TextAlign.start),
                ),
                Padding(
                  padding: EdgeInsets.only(top: 7.w),
                  child: context.text.trade_history_action
                      .toText2(context.ts.label.sp10.w500.style, textAlign: TextAlign.end),
                ),
                Padding(
                  padding: EdgeInsets.only(top: 7.w),
                  child: context.text.trade_history_execution_price
                      .toText2(context.ts.label.sp10.w500.style, textAlign: TextAlign.end),
                ),
              ],
            ),
            TableRow(
              children: [
                Padding(
                  padding: EdgeInsets.only(top: 5.w),
                  child: item.viewType.ifNullOrEmpty("").toText(
                        context.themeColors.labelValue,
                        12.sp,
                        fontWeight: FontWeight.w600,
                        textAlign: TextAlign.start,
                      ),
                ),
                Padding(
                  padding: EdgeInsets.only(top: 5.w),
                  child: OrderWayUtils.getTextFromOrderWayType(context, item.orderWay).ifNullOrEmpty("--").toText(
                        context.themeColors.labelValue,
                        12.sp,
                        fontWeight: FontWeight.w600,
                        textAlign: TextAlign.end,
                      ),
                ),
                Padding(
                  padding: EdgeInsets.only(top: 5.w),
                  child: PriceText(
                    item.pairId,
                    item.donePrice,
                    color: context.themeColors.labelValue,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w600,
                    priceMode: PriceMode.price,
                    enablePrecisionOptimization: true,
                  ),
                ),
              ],
            ),
            TableRow(
              children: [
                Padding(
                  padding: EdgeInsets.only(top: 8.w),
                  child: context.text.trade_history_collateral
                      .toText2(context.ts.label.sp10.w500.style, textAlign: TextAlign.start),
                ),
                Padding(
                  padding: EdgeInsets.only(top: 8.w),
                  child: context.text.trade_history_fee
                      .toText2(context.ts.label.sp10.w500.style, textAlign: TextAlign.end),
                ),
                Padding(
                  padding: EdgeInsets.only(top: 8.w),
                  child: context.text.trade_history_funding_fee
                      .toText2(context.ts.label.sp10.w500.style, textAlign: TextAlign.end),
                ),
              ],
            ),
            TableRow(
              children: [
                Padding(
                  padding: EdgeInsets.only(top: 4.w),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      item.coinLogo
                          .ifNullOrEmpty("")
                          .toImage(width: 16.w, height: 16.w, fit: BoxFit.cover, isCircle: true),
                      UiSizeBox.gapHorizontal(4.w),
                      PriceText(
                        item.coinCode,
                        item.doneVol,
                        priceMode: PriceMode.balance,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(top: 4.w),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      item.coinLogo
                          .ifNullOrEmpty("")
                          .toImage(width: 16.w, height: 16.w, fit: BoxFit.cover, isCircle: true),
                      UiSizeBox.gapHorizontal(4.w),
                      (NumberUtils.isZero(item.doneFee) ? "--" : item.doneFee ?? "--").toText(
                        context.themeColors.labelValue,
                        12.sp,
                        fontWeight: FontWeight.w600,
                        textAlign: TextAlign.end,
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(top: 4.w),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      item.coinLogo.ifNullOrEmpty("").toImage(
                            width: 16.w,
                            height: 16.w,
                            fit: BoxFit.cover,
                            isCircle: true,
                          ),
                      UiSizeBox.gapHorizontal(4.w),
                      NumberUtils.isZero(item.fundingFee)
                          ? "--".toText(
                              context.themeColors.labelValue,
                              12.sp,
                              fontWeight: FontWeight.w600,
                              textAlign: TextAlign.end,
                            )
                          : PriceText(
                              item.coinCode,
                              item.fundingFee,
                              priceMode: PriceMode.balance,
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w600,
                              color: context.themeColors.labelValue,
                            ),
                    ],
                  ),
                ),
              ],
            )
          ],
        ),
      ],
    );
  }
}
