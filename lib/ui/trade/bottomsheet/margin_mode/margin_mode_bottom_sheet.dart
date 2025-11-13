import 'package:iginx/core/extensions/context_ext.dart';
import 'package:iginx/core/utils/position_type_utils.dart';
import 'package:iginx/ui/common/shared/ui_bottom_sheet.dart';
import 'package:iginx/ui/common/shared/ui_size_box.dart';
import 'package:iginx/ui/trade/bloc/trade_bloc.dart';
import 'package:iginx/ui/trade/bloc/trade_event.dart';
import 'package:iginx/ui/trade/widget/mode_option_item_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MarginModeBottomSheet extends StatefulWidget {
  static void show(BuildContext context, PositionType positionType) {
    UiBottomSheet.showBottomSheet(
      context: context,
      title: context.text.trade_margin_mode,
      child: BlocProvider.value(
        value: context.read<TradeBloc>(),
        child: MarginModeBottomSheet(marginMode: positionType),
      ),
      fixedHeight: 355.w,
    );
  }

  final PositionType marginMode;

  const MarginModeBottomSheet({super.key, required this.marginMode});

  @override
  State<StatefulWidget> createState() => _MarginModeBottomSheetState();
}

class _MarginModeBottomSheetState extends State<MarginModeBottomSheet> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InkWell(
          borderRadius: BorderRadius.circular(8.w),
          child: ModeOptionItemWidget(
            title: context.text.trade_margin_mode_cross,
            desc: context.text.trade_margin_mode_cross_description,
            isChecked: !PositionTypeUtils.isIsolated(widget.marginMode),
          ),
          onTap: () {
            context.read<TradeBloc>().add(TradeEvent.updatePositionType(PositionType.cross));
            Navigator.of(context).pop();
          },
        ),
        UiSizeBox.gapVertical(16.w),
        InkWell(
          borderRadius: BorderRadius.circular(8.w),
          child: ModeOptionItemWidget(
            title: context.text.trade_margin_mode_isolated,
            desc: context.text.trade_margin_mode_isolated_description,
            isChecked: PositionTypeUtils.isIsolated(widget.marginMode),
          ),
          onTap: () {
            context.read<TradeBloc>().add(TradeEvent.updatePositionType(PositionType.isolated));
            Navigator.of(context).pop();
          },
        )
      ],
    );
  }
}
