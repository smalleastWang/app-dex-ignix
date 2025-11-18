import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/core/extensions/string_ext.dart';
import 'package:ignix/core/utils/number_utils.dart';
import 'package:ignix/generated/assets.gen.dart';
import 'package:ignix/generated/colors.gen.dart';
import 'package:ignix/ui/common/shared/ui_bottom_sheet.dart';
import 'package:ignix/ui/common/shared/ui_size_box.dart';
import 'package:ignix/ui/common/shared/ui_text.dart';
import 'package:ignix/ui/common/widgets/number_text_field/number_text_field_widget.dart';
import 'package:ignix/ui/trade_active_position/bloc/active_position_bloc.dart';
import 'package:ignix/ui/trade_active_position/bloc/active_position_event.dart';
import 'package:ignix/ui/trade_active_position/bloc/active_position_state.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AdjustCollateralBottomSheet extends StatefulWidget {
  static void show(BuildContext context, {required String? positionId}) {
    if (positionId.isNullOrEmpty()) return;

    UiBottomSheet.showBottomSheet(
      context: context,
      title: context.text.trade_adjust_collateral,
      child: BlocProvider.value(
        value: context.read<ActivePositionBloc>(),
        child: AdjustCollateralBottomSheet(positionId: positionId!),
      ),
      maxHeightFactor: 0.55,
    );
  }

  final String positionId;
  const AdjustCollateralBottomSheet({super.key, required this.positionId});

  @override
  State<StatefulWidget> createState() => _AdjustCollateralBottomSheetState();
}

class _AdjustCollateralBottomSheetState extends State<AdjustCollateralBottomSheet> {
  bool isAdd = true;

  final TextEditingController newCollateralTextController = TextEditingController();
  final FocusNode _adjustCollateralFocusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _adjustCollateralFocusNode.requestFocus();
    });
  }

  @override
  void dispose() {
    newCollateralTextController.dispose();
    _adjustCollateralFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ActivePositionBloc, ActivePositionState>(
      listener: (context, state) {
        if (state.message != null &&
            (state.message!.type == ActivePositionMessageType.successSubmitAddCollateral ||
                state.message!.type == ActivePositionMessageType.successSubmitRemoveCollateral)) {
          Navigator.of(context).pop();
        }
      },
      child: BlocBuilder<ActivePositionBloc, ActivePositionState>(
        builder: (context, state) {
          final positionItemWrap =
              state.positions.firstWhereOrNull((element) => element.position.id == widget.positionId);

          if (positionItemWrap == null) {
            return SizedBox.shrink();
          }

          return Column(
            mainAxisSize: MainAxisSize.max,
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        height: 36.w,
                        decoration: BoxDecoration(
                          color: context.themeColors.bgTradeModeSwitch,
                          borderRadius: BorderRadius.circular(8.w),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor:
                                      isAdd ? context.themeColors.main : context.themeColors.bgTradeModeSwitch,
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.w)),
                                  shadowColor: Colors.transparent,
                                ),
                                onPressed: () {
                                  setState(() {
                                    isAdd = true;
                                  });
                                  _adjustCollateralFocusNode.requestFocus();
                                  context.read<ActivePositionBloc>().add(
                                        ActivePositionEvent.updateCollateral(
                                            widget.positionId, true, newCollateralTextController.text),
                                      );
                                },
                                child: context.text.trade_adjust_collateral_add.toText(
                                  isAdd
                                      ? context.themeColors.tradeModeSwitchActiveText
                                      : context.themeColors.tradeModeSwitchInactiveText,
                                  14.sp,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                            UiSizeBox.gapHorizontal(8.w),
                            Expanded(
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor:
                                      !isAdd ? context.themeColors.red : context.themeColors.bgTradeModeSwitch,
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.w)),
                                  shadowColor: Colors.transparent,
                                ),
                                onPressed: () {
                                  setState(() {
                                    isAdd = false;
                                  });
                                  _adjustCollateralFocusNode.requestFocus();
                                  context.read<ActivePositionBloc>().add(
                                        ActivePositionEvent.updateCollateral(
                                            widget.positionId, false, newCollateralTextController.text),
                                      );
                                },
                                child: context.text.trade_adjust_collateral_remove.toText(
                                  isAdd
                                      ? context.themeColors.tradeModeSwitchInactiveText
                                      : context.themeColors.tradeModeSwitchActiveText,
                                  14.sp,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      UiSizeBox.gapVertical(12.w),
                      Container(
                        decoration: BoxDecoration(
                          color: context.themeColors.bgTextField,
                          borderRadius: BorderRadius.all(Radius.circular(8.w)),
                        ),
                        height: 36.w,
                        padding: EdgeInsets.symmetric(horizontal: 12.w),
                        alignment: Alignment.center,
                        child: NumberTextFieldWidget(
                          precision: 2,
                          controller: newCollateralTextController,
                          focusNode: _adjustCollateralFocusNode,
                          hintText: context.text.trade_adjust_collateral_amount,
                          textAlign: TextAlign.end,
                          prefix: context.text.trade_adjust_collateral_amount
                              .toText2(context.ts.labelValue.sp12.w500.style),
                          suffix: context.text.trade_usdt
                              .toText(context.themeColors.label, 12.sp, fontWeight: FontWeight.w400),
                          onChanged: (newValue) {
                            context
                                .read<ActivePositionBloc>()
                                .add(ActivePositionEvent.updateCollateral(widget.positionId, isAdd, newValue));
                          },
                        ),
                      ),
                      UiSizeBox.gapVertical(8.w),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          (isAdd
                                  ? context.text.trade_adjust_collateral_addable
                                  : context.text.trade_adjust_collateral_removable)
                              .toText(context.themeColors.label, 12.sp, fontWeight: FontWeight.w400),
                          Spacer(),
                          NumberUtils.formatFixed(
                            (isAdd
                                ? positionItemWrap.userEnterPositionParams.addCollateral
                                : positionItemWrap.userEnterPositionParams.removeCollateral),
                            padWithZero: true,
                          ).toText(context.themeColors.labelValue, 12.sp, fontWeight: FontWeight.w400)
                        ],
                      ),
                      UiSizeBox.gapVertical(16.w),
                      Divider(color: context.themeColors.divider, height: 0.5.w),
                      UiSizeBox.gapVertical(16.w),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          "${context.text.trade_adjust_collateral_collateral} (USDT)"
                              .toText(context.themeColors.label, 12.sp, fontWeight: FontWeight.w400),
                          Spacer(),
                          NumberUtils.formatFixed(
                            positionItemWrap.position.im.ifNullOrEmpty("0"),
                          ).toText(
                            context.themeColors.labelValue,
                            12.sp,
                            fontWeight: FontWeight.w500,
                          ),
                          UiSizeBox.gapHorizontal(4.w),
                          Assets.images_icons_ic_collateral_change_to.svg(width: 12.w, height: 8.w),
                          UiSizeBox.gapHorizontal(4.w),
                          NumberUtils.formatFixed(
                            positionItemWrap.calculatedPositionParams.newCollateral.ifNullOrEmpty("0"),
                          ).toText(
                            context.themeColors.labelValue,
                            12.sp,
                            fontWeight: FontWeight.w500,
                          )
                        ],
                      ),
                      UiSizeBox.gapVertical(16.w),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          context.text.trade_adjust_collateral_leverage
                              .toText(context.themeColors.label, 12.sp, fontWeight: FontWeight.w400),
                          Spacer(),
                          ("${positionItemWrap.position.leverage.ifNullOrEmpty("0")}x")
                              .toText(context.themeColors.labelValue, 12.sp, fontWeight: FontWeight.w500),
                          UiSizeBox.gapHorizontal(4.w),
                          Assets.images_icons_ic_collateral_change_to.svg(width: 12.w, height: 8.w),
                          UiSizeBox.gapHorizontal(4.w),
                          ("${positionItemWrap.calculatedPositionParams.newLeverage.ifNullOrEmpty("0")}x")
                              .toText(context.themeColors.labelValue, 12.sp, fontWeight: FontWeight.w500)
                        ],
                      ),
                      UiSizeBox.gapVertical(16.w),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          (isAdd
                                  ? "${context.text.trade_adjust_collateral_cost} (USDT)"
                                  : "${context.text.trade_adjust_collateral_receive} (USDT)")
                              .toText(context.themeColors.label, 12.sp, fontWeight: FontWeight.w400),
                          Spacer(),
                          NumberUtils.formatFixed(
                            (isAdd
                                ? positionItemWrap.userEnterPositionParams.addCollateral
                                : positionItemWrap.userEnterPositionParams.removeCollateral),
                            padWithZero: true,
                          ).toText(
                            context.themeColors.labelValue,
                            12.sp,
                            fontWeight: FontWeight.w500,
                          )
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              UiSizeBox.gapVertical(16.w),
              SizedBox(
                height: 36.w,
                width: double.infinity,
                child: ElevatedButton(
                  style: ButtonStyle(
                    backgroundColor: WidgetStateProperty.resolveWith<Color>(
                      (states) {
                        if (states.contains(WidgetState.disabled)) {
                          return context.themeColors.btnBgCancel;
                        }
                        return isAdd ? context.themeColors.main : context.themeColors.red;
                      },
                    ),
                    foregroundColor: WidgetStateProperty.resolveWith<Color>(
                      (states) {
                        if (states.contains(WidgetState.disabled)) {
                          return context.themeColors.btnTextCancel;
                        }
                        return ColorName.white;
                      },
                    ),
                    textStyle: WidgetStateProperty.all(context.ts.sp14.w600.style),
                    elevation: WidgetStateProperty.all(0),
                    padding: WidgetStateProperty.all(EdgeInsets.zero),
                  ),
                  onPressed: newCollateralTextController.text.isNotEmpty &&
                          !NumberUtils.isZero(newCollateralTextController.text)
                      ? () {
                          context
                              .read<ActivePositionBloc>()
                              .add(ActivePositionEvent.submitCollateral(widget.positionId, isAdd));
                        }
                      : null,
                  child: Text(
                    isAdd ? context.text.trade_adjust_collateral_add : context.text.trade_adjust_collateral_remove,
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
