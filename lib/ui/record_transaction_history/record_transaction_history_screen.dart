import 'package:ignix/core/constants.dart';
import 'package:ignix/core/di/injection_locator.dart';
import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/core/extensions/image_ext.dart';
import 'package:ignix/core/extensions/string_ext.dart';
import 'package:ignix/core/utils/fee_mode_utils.dart';
import 'package:ignix/core/utils/number_utils.dart';
import 'package:ignix/core/utils/order_mode_utils.dart';
import 'package:ignix/core/utils/order_way_utils.dart';
import 'package:ignix/core/utils/time_utils.dart';
import 'package:ignix/core/utils/transaction_type_utils.dart';
import 'package:ignix/generated/colors.gen.dart';
import 'package:ignix/ui/common/shared/ui_size_box.dart';
import 'package:ignix/ui/common/widgets/empty_data_widget.dart';
import 'package:ignix/ui/record_transaction_history/bloc/transaction_history_bloc.dart';
import 'package:ignix/ui/record_transaction_history/bloc/transaction_history_event.dart';
import 'package:ignix/ui/record_transaction_history/bloc/transaction_history_state.dart';
import 'package:ignix/ui/trade/dialog/roi_calculator_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RecordTransactionHistoryScreen extends StatefulWidget {
  const RecordTransactionHistoryScreen({super.key});

  @override
  State<StatefulWidget> createState() => _RecordTransactionHistoryScreenState();
}

class _RecordTransactionHistoryScreenState extends State<RecordTransactionHistoryScreen> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<TransactionHistoryBloc>()..add(const TransactionHistoryEvent.loadInitial()),
      child: BlocBuilder<TransactionHistoryBloc, TransactionHistoryState>(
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
                    onPressed: () =>
                        context.read<TransactionHistoryBloc>().add(const TransactionHistoryEvent.refresh()),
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
                context.read<TransactionHistoryBloc>().add(const TransactionHistoryEvent.refresh());
              },
              child: NotificationListener<ScrollNotification>(
                onNotification: (scrollInfo) {
                  if (scrollInfo is ScrollEndNotification) {
                    final metrics = scrollInfo.metrics;
                    if (metrics.pixels >= metrics.maxScrollExtent * 0.9) {
                      context.read<TransactionHistoryBloc>().add(const TransactionHistoryEvent.loadMore());
                    }
                  }
                  return false;
                },
                child: ListView.separated(
                  padding: EdgeInsets.symmetric(vertical: 12.w),
                  separatorBuilder: (context, index) {
                    return Padding(
                      padding: EdgeInsets.only(top: 14.w, bottom: 14.w),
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
                    return _buildTransactionHistoryItem(state.items[index]);
                  },
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildTransactionHistoryItem(TransactionHistoryItemState itemWrap) {
    final isNeedShowRoiCalculator = TransactionTypeUtils.convert(itemWrap.item?.action) == TransactionType.pnl &&
        FeeModeUtils.convert(itemWrap.item?.feeMode) == FeeMode.profitShare &&
        NumberUtils.isGreaterThanZero(itemWrap.item?.amount);
    final isNeedShowLiquidateDialog = TransactionTypeUtils.convert(itemWrap.item?.action) == TransactionType.pnl &&
        OrderModeUtils.isLiquidate(OrderModeUtils.convert(itemWrap.item?.orderMode));

    return InkWell(
      onTap: () {
        if ((itemWrap.item?.coinName.isNullOrEmpty() ?? true) || (itemWrap.item?.symbol.isNullOrEmpty() ?? true)) {
          return;
        }

        if (isNeedShowRoiCalculator) {
          RoiCalculatorDialog.show(
            context,
            coinName: itemWrap.item?.coinName ?? "",
            symbolName: itemWrap.item?.symbol ?? "",
          );
        } else if (isNeedShowLiquidateDialog) {
          _showLiquidateDialog(context);
        }
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              (itemWrap.item?.symbol != null
                      ? "${itemWrap.item?.symbol}/${CoinCodeConstants.usdt_name}"
                      : CoinCodeConstants.usdt_name)
                  .toText2(context.ts.labelValue.sp12.w600.style),
              UiSizeBox.gapHorizontal(8.w),
              if (!NumberUtils.isZero(itemWrap.item?.leverage))
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.w),
                  decoration: BoxDecoration(
                    color: NumberUtils.isZero(itemWrap.item?.orderWay?.toString())
                        ? context.themeColors.btnBgCancel
                        : OrderWayUtils.isLongByType(itemWrap.item?.orderWay)
                            ? ColorName.main
                            : ColorName.red,
                    borderRadius: BorderRadius.circular(4.w),
                  ),
                  alignment: Alignment.center,
                  child: "${NumberUtils.round(itemWrap.item!.leverage.ifNullOrEmpty("0"), precision: 1)}x"
                      .toText(ColorName.white, 10.sp, fontWeight: FontWeight.w500),
                ),
              Spacer(),
              TimeUtils.formatTimestamp(itemWrap.item?.createdAt).toText2(context.ts.label.sp10.w500.style),
            ],
          ),
          UiSizeBox.gapVertical(7.w),
          Table(
            columnWidths: const {
              0: FlexColumnWidth(1.5),
              1: FlexColumnWidth(1),
              2: FlexColumnWidth(1),
            },
            children: [
              TableRow(
                children: [
                  context.text.transaction_history_type
                      .toText2(context.ts.label.sp10.w500.style, textAlign: TextAlign.start),
                  context.text.transaction_history_currency
                      .toText2(context.ts.label.sp10.w500.style, textAlign: TextAlign.start),
                  context.text.transaction_history_amount
                      .toText2(context.ts.label.sp10.w500.style, textAlign: TextAlign.end),
                ],
              ),
              TableRow(
                children: [
                  Padding(
                    padding: EdgeInsets.only(top: 5.w),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        TransactionTypeUtils.getTextForType(
                          context,
                          TransactionTypeUtils.convert(itemWrap.item?.action),
                          itemWrap.item?.orderMode,
                        ).toText(
                          context.themeColors.labelValue,
                          12.sp,
                          fontWeight: FontWeight.w600,
                        )
                      ],
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(top: 5.w),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        (itemWrap.item?.coinLogo ?? "").toImage(
                          width: 20.w,
                          height: 20.w,
                          fit: BoxFit.cover,
                          isCircle: true,
                        ),
                        UiSizeBox.gapHorizontal(4.w),
                        (itemWrap.item?.coinName ?? "").toText(
                          context.themeColors.labelValue,
                          12.sp,
                          fontWeight: FontWeight.w600,
                        )
                      ],
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(top: 5.w),
                    child: (itemWrap.item?.amount ?? "").toText(
                      context.themeColors.labelValue,
                      12.sp,
                      fontWeight: FontWeight.w600,
                      isUnderline: isNeedShowRoiCalculator || isNeedShowLiquidateDialog,
                      textAlign: TextAlign.end,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Future<void> _showLiquidateDialog(BuildContext context) async {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: EdgeInsets.zero,
          child: Container(
            width: 320.w,
            height: 160.w,
            decoration: BoxDecoration(
              color: ColorName.ff242424,
              borderRadius: BorderRadius.circular(16.w),
            ),
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                context.text.trade_transaction_history_pnl_liquidation.toText(
                  ColorName.ff808080,
                  12.sp,
                  fontWeight: FontWeight.w400,
                  maxLines: 5,
                ),
                SizedBox(height: 24.w),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: ColorName.main,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.w),
                      ),
                      textStyle: TextStyle(
                        color: ColorName.white,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    onPressed: () {
                      Navigator.of(dialogContext).pop();
                    },
                    child: Text(context.text.trade_transaction_history_pnl_liquidation_ok),
                  ),
                ),
                SizedBox(height: 12.w),
              ],
            ),
          ),
        );
      },
    );
  }
}
