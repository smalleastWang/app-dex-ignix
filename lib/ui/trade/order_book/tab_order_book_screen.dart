import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ignix/core/di/injection_locator.dart';
import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/core/extensions/string_ext.dart';
import 'package:ignix/generated/assets.gen.dart';
import 'package:ignix/service/decimal_config_service.dart';
import 'package:ignix/ui/common/shared/ui_bottom_sheet.dart';
import 'package:ignix/ui/common/shared/ui_list_item.dart';
import 'package:ignix/ui/common/shared/ui_size_box.dart';
import 'package:ignix/ui/common/utils/string_utils.dart';
import 'package:ignix/ui/trade/bloc/trade_bloc.dart';
import 'package:ignix/ui/trade/bloc/trade_state.dart';
import 'dart:math' as math;
import 'package:ignix/ui/trade/order_book/bloc/order_book_bloc.dart';
import 'package:ignix/ui/trade/order_book/bloc/order_book_event.dart';
import 'package:ignix/ui/trade/order_book/bloc/order_book_state.dart';

enum BuyOrSell {
  buy,
  sell,
}

class TabOrderBookScreen extends StatefulWidget {
  const TabOrderBookScreen({super.key});

  @override
  State<TabOrderBookScreen> createState() => _TabOrderBookScreenState();
}

class _TabOrderBookScreenState extends State<TabOrderBookScreen> {

  @override
  Widget build(BuildContext context) {
    return BlocListener<TradeBloc, TradeState>(
      listener: (context, state) {
        context.read<OrderBookBloc>().add(
          OrderBookEvent.initial(state.uiNeedShowParams?.pairInfo),
        );
      },
      listenWhen: (previous, current) => previous.uiNeedShowParams?.pairInfo?.pairId != current.uiNeedShowParams?.pairInfo?.pairId,
      child: BlocBuilder<OrderBookBloc, OrderBookState>(
        builder: (context, state) => SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 0.w, vertical: 0.w),
          child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildSelect('Buy (${state.buyCurrency})', () {
                  bottomsheet(
                    context,
                    (state) => state.buyCurrency,
                    (currency) {
                      context.read<OrderBookBloc>().add(OrderBookEvent.setBuyCurrency(currency));
                    },
                  );
                }),
                _buildSelect(
                  state.precision.label, () {
                  accBottomsheet(context);
                }),
                _buildSelect('Sell (${state.sellCurrency})', () {
                  bottomsheet(
                    context,
                    (state) => state.sellCurrency,
                    (currency) {
                      context.read<OrderBookBloc>().add(OrderBookEvent.setSellCurrency(currency));
                    },
                  );
                })
              ],
            ),
            Row(
              children: [
                _buildList(
                  state.buy.take(20).toList(), BuyOrSell.buy,
                  state.defBuyCurrency != state.buyCurrency,
                  state.precision.decimal
                ),
                _buildList(
                  state.sell.take(20).toList(), BuyOrSell.sell,
                  state.defSellCurrency != state.sellCurrency,
                  state.precision.decimal
                ),
              ]
            )
          ],
          ),
        )
      )
    );
  }

  Widget _buildSelect(String text, Function() onTap) {
    return InkWell(
      onTap: onTap,
      child: Row(
        children: [
          // Text(text),
          text.toText(context.themeColors.labelValue, 11.sp),
          UiSizeBox.gapHorizontal(4.w),
          Icon(
            Icons.arrow_drop_down,
            color: context.colorScheme.onPrimary,
            size: 24.w,
          )
        ]
      ),
    );
  }

  Widget _buildList(List<List<String>> list, BuyOrSell type, bool needCount, int decimal) {
    return Expanded(
      child: Column(
        children: () {
          final maxAmount = list.fold<double>(0.0, (prev, cur) {
            final v = double.tryParse(cur[1]) ?? 0.0;
            return math.max(prev, v);
          });
          return list.map((e) {
            final amount = double.tryParse(e[1]) ?? 0.0;
            final widthFactor = maxAmount == 0.0 ? 0.0 : (amount / maxAmount).clamp(0.0, 1.0);
            final barColor = (type == BuyOrSell.buy ? context.themeColors.priceUp : context.themeColors.priceDown).withValues(alpha: 0.14);
            return LayoutBuilder(
              builder: (context, constraints) {
                final barWidth = constraints.maxWidth * widthFactor;
                return SizedBox(
                  height: 18.w,
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: Align(
                          alignment: type == BuyOrSell.buy ? Alignment.centerRight : Alignment.centerLeft,
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.easeOut,
                            width: barWidth,
                            height: 18.w,
                            color: barColor,
                          ),
                        ),
                      ),
                      Padding(
                        padding: type == BuyOrSell.buy ? EdgeInsets.only(right: 5.w) : EdgeInsets.only(left: 5.w),
                        child: Align(
                          alignment: Alignment.center,
                          child: Row(
                            textDirection: type == BuyOrSell.buy ? TextDirection.rtl : TextDirection.ltr,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              e[0]
                                  .formatNumber(decimalDigits: decimal)
                                  .toText(
                                      type == BuyOrSell.buy
                                          ? context.themeColors.priceUp
                                          : context.themeColors.priceDown,
                                      10.sp),
                              (needCount ? (e[0].toDouble * e[1].toDouble).toString() : e[1])
                                  .toText(context.themeColors.labelValue, 10.sp),
                            ],
                          ),
                        ),
                      )
                    ],
                  ),
                );
              },
            );
          }).toList();
        }(),
      ),
    );
  }


  accBottomsheet(BuildContext context) {
    UiBottomSheet.showBottomSheet(
      context: context,
      title: 'Select Precision',
      child: BlocProvider.value(
        value: context.read<OrderBookBloc>(),
        child: BlocBuilder<OrderBookBloc, OrderBookState>(
          builder: (context, state) {
            final items = state.precisionList;
            return ListView.builder(
              itemCount: items.length,
              itemBuilder: (context, index) {
                final precision = items[index];
                return UiListItem.listItem(
                  context,
                  title: precision.label,
                  height: 46.w,
                  trailingSvg: precision.decimal == state.precision.decimal
                      ? Assets.images_icons_ic_selected
                      : null,
                  onTap: () {
                    context.read<OrderBookBloc>().add(OrderBookEvent.setPrecision(precision));
                    Navigator.of(context).pop();
                  },
                ) ;
              },
            );
          },
        ),
      ),
      fixedHeight: 320.h,
    );
  }
  
  bottomsheet(BuildContext context, String Function(OrderBookState) selector, void Function(String) onSelect) {
    UiBottomSheet.showBottomSheet(
      context: context,
      title: 'Select Currency',
      child: MultiBlocProvider(
        providers: [
          BlocProvider.value(value: context.read<OrderBookBloc>()),
          BlocProvider.value(value: context.read<TradeBloc>()),
        ],
        child: BlocSelector<OrderBookBloc, OrderBookState, String?>(
          selector: selector,
          builder: (context, selected) {
            return BlocSelector<TradeBloc, TradeState, TradePairInfo?>(
              selector: (state) => state.uiNeedShowParams?.pairInfo,
              builder: (context, pairInfo) {
                if (pairInfo == null || pairInfo.baseToken == null || pairInfo.quoteToken == null) {
                  return const SizedBox.shrink();
                }
                return Column(
                  children: [pairInfo.baseToken!, pairInfo.quoteToken!].map((currency) {
                    return UiListItem.listItem(
                      context,
                      title: currency,
                      trailingSvg: selected == currency
                          ? Assets.images_icons_ic_selected
                          : null,
                      onTap: () {
                        onSelect(currency);
                        Navigator.of(context).pop();
                      },
                    );
                  }).toList(),
                );
              },
            );
          },
        ),
      ),
      fixedHeight: 204.h,
    );
  }
}
