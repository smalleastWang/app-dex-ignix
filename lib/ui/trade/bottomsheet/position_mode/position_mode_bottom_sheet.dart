import 'package:iginx/core/extensions/context_ext.dart';
import 'package:iginx/core/extensions/string_ext.dart';
import 'package:iginx/core/utils/position_mode_utils.dart';
import 'package:iginx/generated/assets.gen.dart';
import 'package:iginx/generated/colors.gen.dart';
import 'package:iginx/ui/common/shared/ui_bottom_sheet.dart';
import 'package:iginx/ui/common/shared/ui_size_box.dart';
import 'package:iginx/ui/trade/bloc/trade_bloc.dart';
import 'package:iginx/ui/trade/bloc/trade_event.dart';
import 'package:iginx/ui/trade/widget/mode_option_item_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PositionModeBottomSheet extends StatefulWidget {
  static void show(BuildContext context, PositionMode currentPositionMode) {
    UiBottomSheet.showBottomSheet(
      context: context,
      title: context.text.trade_position_mode,
      child: BlocProvider.value(
        value: context.read<TradeBloc>(),
        child: PositionModeBottomSheet(currentPositionMode: currentPositionMode),
      ),
      fixedHeight: 390.w,
    );
  }

  final PositionMode currentPositionMode;

  const PositionModeBottomSheet({super.key, required this.currentPositionMode});

  @override
  State<StatefulWidget> createState() => _PositionModeBottomSheetState();
}

class _PositionModeBottomSheetState extends State<PositionModeBottomSheet> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        InkWell(
          borderRadius: BorderRadius.circular(8.w),
          child: ModeOptionItemWidget(
            title: context.text.trade_position_mode_one_way,
            desc: context.text.trade_position_mode_one_way_description,
            isChecked: PositionModeUtils.isOneWay(widget.currentPositionMode),
          ),
          onTap: () {
            context.read<TradeBloc>().add(TradeEvent.updatePositionMode(PositionMode.oneWay));
            Navigator.of(context).pop();
          },
        ),
        UiSizeBox.gapVertical(16.w),
        InkWell(
          borderRadius: BorderRadius.circular(8.w),
          child: ModeOptionItemWidget(
            title: context.text.trade_position_mode_hedge,
            desc: context.text.trade_position_mode_hedge_description,
            isChecked: PositionModeUtils.isHedge(widget.currentPositionMode),
          ),
          onTap: () {
            context.read<TradeBloc>().add(TradeEvent.updatePositionMode(PositionMode.hedge));
            Navigator.of(context).pop();
          },
        ),
        UiSizeBox.gapVertical(16.w),
        InkWell(
          borderRadius: BorderRadius.circular(8.w),
          child: ModeOptionItemWidget(
            title: context.text.trade_position_mode_atomic,
            desc: context.text.trade_position_mode_atomic_description,
            isChecked: PositionModeUtils.isAtomic(widget.currentPositionMode),
          ),
          onTap: () {
            context.read<TradeBloc>().add(TradeEvent.updatePositionMode(PositionMode.atomic));
            Navigator.of(context).pop();
          },
        )
      ],
    );
  }
}
