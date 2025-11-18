import 'package:ignix/core/extensions/string_ext.dart';
import 'package:ignix/core/utils/order_type_utils.dart';
import 'package:ignix/generated/assets.gen.dart';
import 'package:ignix/generated/colors.gen.dart';
import 'package:ignix/ui/common/shared/ui_bottom_sheet.dart';
import 'package:ignix/ui/trade/bloc/trade_bloc.dart';
import 'package:ignix/ui/trade/bloc/trade_event.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OrderTypeBottomSheet extends StatefulWidget {
  static void show(BuildContext context, OrderType currentOrderType) {
    UiBottomSheet.showBottomSheet(
      maxHeightFactor: 0.3,
      context: context,
      child: BlocProvider.value(
        value: context.read<TradeBloc>(),
        child: OrderTypeBottomSheet(currentOrderType: currentOrderType),
      ),
    );
  }

  final OrderType currentOrderType;

  const OrderTypeBottomSheet({super.key, required this.currentOrderType});

  @override
  State<StatefulWidget> createState() => _OrderTypeBottomSheetState();
}

class _OrderTypeBottomSheetState extends State<OrderTypeBottomSheet> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InkWell(
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 20.w),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                OrderTypeUtils.getTextForTypeWithOrder(context, OrderType.market)
                    .toText(ColorName.white, 14.sp, fontWeight: FontWeight.w500),
                Spacer(),
                (OrderType.market == widget.currentOrderType
                        ? Assets.images_icons_ic_circle_checked
                        : Assets.images_icons_ic_circle_uncheck)
                    .svg(
                  width: 20.w,
                  height: 20.w,
                ),
              ],
            ),
          ),
          onTap: () {
            context.read<TradeBloc>().add(TradeEvent.updateOrderType(OrderType.market));
            Navigator.of(context).pop();
          },
        ),
        Divider(color: ColorName.ff242424, height: 1.w),
        InkWell(
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 20.w),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                OrderTypeUtils.getTextForTypeWithOrder(context, OrderType.limit)
                    .toText(ColorName.white, 14.sp, fontWeight: FontWeight.w500),
                Spacer(),
                (OrderType.limit == widget.currentOrderType
                        ? Assets.images_icons_ic_circle_checked
                        : Assets.images_icons_ic_circle_uncheck)
                    .svg(
                  width: 20.w,
                  height: 20.w,
                ),
              ],
            ),
          ),
          onTap: () {
            context.read<TradeBloc>().add(TradeEvent.updateOrderType(OrderType.limit));
            Navigator.of(context).pop();
          },
        )
      ],
    );
  }
}
