import 'package:iginx/core/extensions/context_ext.dart';
import 'package:iginx/core/extensions/image_ext.dart';
import 'package:iginx/core/extensions/string_ext.dart';
import 'package:iginx/core/utils/number_utils.dart';
import 'package:iginx/core/utils/order_way_utils.dart';
import 'package:iginx/core/utils/position_type_utils.dart';
import 'package:iginx/generated/colors.gen.dart';
import 'package:iginx/ui/common/shared/ui_bottom_sheet.dart';
import 'package:iginx/ui/common/shared/ui_size_box.dart';
import 'package:iginx/ui/common/widgets/number_text_field/number_text_field_widget.dart';
import 'package:iginx/ui/trade_active_position/bloc/active_position_bloc.dart';
import 'package:iginx/ui/trade_active_position/bloc/active_position_state.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PositionLimitCloseBottomSheet extends StatefulWidget {
  static void show(BuildContext context, String positionId) {
    UiBottomSheet.showBottomSheet(
      context: context,
      title: context.text.trade_active_position_limit_close,
      child: BlocProvider.value(
        value: context.read<ActivePositionBloc>(),
        child: PositionLimitCloseBottomSheet(positionId: positionId),
      ),
    );
  }

  final String positionId;
  const PositionLimitCloseBottomSheet({super.key, required this.positionId});

  @override
  State<StatefulWidget> createState() => _PositionLimitCloseBottomSheetState();
}

class _PositionLimitCloseBottomSheetState extends State<PositionLimitCloseBottomSheet> {
  final TextEditingController limitPriceTextController = TextEditingController();

  @override
  void initState() {
    final state = context.read<ActivePositionBloc>().state;
    final positionWrap = state.positions.firstWhereOrNull((element) => element.position.id == widget.positionId);
    if (positionWrap == null) return;
    limitPriceTextController.text = positionWrap.indexPrice;

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ActivePositionBloc, ActivePositionState>(
      builder: (context, state) {
        final positionWrap = state.positions.firstWhereOrNull((element) => element.position.id == widget.positionId);
        if (positionWrap == null) return const SizedBox.shrink();

        final position = positionWrap.position;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // logo / symbol / leverage / margin type
            Row(
              children: [
                (position.pairLogo ?? "").toImage(width: 28.w, height: 28.w, fit: BoxFit.cover),
                UiSizeBox.gapHorizontal(8.w),
                "${position.symbol ?? ""}/${position.coinName ?? ""}"
                    .toText(ColorName.white, 14.sp, fontWeight: FontWeight.w600),
                UiSizeBox.gapHorizontal(8.w),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.w),
                  decoration: BoxDecoration(
                    color: OrderWayUtils.isLongByType(position.side) ? ColorName.main : ColorName.red,
                    borderRadius: BorderRadius.circular(8.w),
                  ),
                  alignment: Alignment.center,
                  child: "${NumberUtils.round(position.leverage.ifNullOrEmpty("0"), precision: 1)}x"
                      .toText(ColorName.white, 12.sp, fontWeight: FontWeight.w400),
                ),
                UiSizeBox.gapHorizontal(4.w),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.w),
                  decoration: BoxDecoration(color: ColorName.ff242424, borderRadius: BorderRadius.circular(8.w)),
                  alignment: Alignment.center,
                  child: PositionTypeUtils.getTextForType(
                    context,
                    PositionTypeUtils.convert(position.marginType),
                  ).toText(ColorName.white, 12.sp, fontWeight: FontWeight.w400),
                ),
              ],
            ),
            UiSizeBox.gapVertical(12.w),
          ],
        );
      },
    );
  }
}
