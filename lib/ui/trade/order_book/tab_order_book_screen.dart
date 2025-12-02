import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/core/extensions/string_ext.dart';
import 'package:ignix/generated/assets.gen.dart';
import 'package:ignix/ui/common/shared/ui_bottom_sheet.dart';
import 'package:ignix/ui/common/shared/ui_list_item.dart';
import 'package:ignix/ui/common/shared/ui_size_box.dart';
import 'package:ignix/ui/common/utils/string_utils.dart';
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
    return BlocBuilder<OrderBookBloc, OrderBookState>(
      builder: (context, state) => SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 0.w, vertical: 0.w),
        child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildSelect('Buy (${state.buyCurrency.label})', () {
                bottomsheet(
                  context,
                  (state) => state.buyCurrency,
                  (currency) {
                    context.read<OrderBookBloc>().add(OrderBookEvent.setBuyCurrency(currency));
                  },
                );
              }),
              _buildSelect(state.accuracyType.label, () {
                accBottomsheet(context);
              }),
              _buildSelect('Sell (${state.sellCurrency.label})', () {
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
              _buildList(state.buy, BuyOrSell.buy),
              _buildList(state.sell, BuyOrSell.sell),
            ],
          )
        ],
        ),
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

  Widget _buildList(List<List<String>> list, BuyOrSell type) {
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
                          e[0].formatted2.toText(type == BuyOrSell.buy ? context.themeColors.priceUp : context.themeColors.priceDown, 10.sp),
                          e[1].toText(context.themeColors.labelValue, 10.sp),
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
      title: 'Select Accuracy',
      child: BlocProvider.value(
        value: context.read<OrderBookBloc>(),
        child: BlocSelector<OrderBookBloc, OrderBookState, AccuracyType>(
          selector: (state) => state.accuracyType,
          builder: (context, selected) {
            return Column(
              children: AccuracyType.values.map((accuracy) {
                return UiListItem.listItem(
                  context,
                  title: accuracy.label,
                  trailingSvg: selected == accuracy
                      ? Assets.images_icons_ic_selected
                      : null,
                  onTap: () => context.read<OrderBookBloc>().add(OrderBookEvent.setAccuracyType(accuracy)),
                );
              }).toList(),
            );
          },
        ),
      ),
      fixedHeight: 320.h,
    );
  }
  
  bottomsheet(BuildContext context, CurrencyType Function(OrderBookState) selector, void Function(CurrencyType) onSelect) {
    UiBottomSheet.showBottomSheet(
      context: context,
      title: 'Select Currency',
      child: BlocProvider.value(
        value: context.read<OrderBookBloc>(),
        child: BlocSelector<OrderBookBloc, OrderBookState, CurrencyType>(
          selector: selector,
          builder: (context, selected) {
            return Column(
              children: CurrencyType.values.map((currency) {
                return UiListItem.listItem(
                  context,
                  title: currency.label,
                  trailingSvg: selected == currency
                      ? Assets.images_icons_ic_selected
                      : null,
                  onTap: () => onSelect(currency),
                );
              }).toList(),
            );
          },
        ),
      ),
      fixedHeight: 204.h,
    );
  }
}
