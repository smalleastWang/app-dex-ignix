import 'package:ignix/core/constants.dart';
import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/core/extensions/image_ext.dart';
import 'package:ignix/core/extensions/string_ext.dart';
import 'package:ignix/core/utils/fee_mode_utils.dart';
import 'package:ignix/core/utils/number_utils.dart';
import 'package:ignix/core/utils/order_type_utils.dart';
import 'package:ignix/core/utils/order_way_utils.dart';
import 'package:ignix/core/utils/position_type_utils.dart';
import 'package:ignix/generated/assets.gen.dart';
import 'package:ignix/generated/colors.gen.dart';
import 'package:ignix/ui/common/shared/ui_size_box.dart';
import 'package:ignix/ui/common/shared/ui_text.dart';
import 'package:ignix/ui/common/widgets/empty_data_widget.dart';
import 'package:ignix/ui/common/widgets/price_text.dart';
import 'package:ignix/ui/settings/bloc/account_bloc.dart';
import 'package:ignix/ui/trade/bottomsheet/adjust_collateral/adjust_collateral_bottom_sheet.dart';
import 'package:ignix/ui/trade/bottomsheet/close_order_confirm/close_order_confirm_bottom_sheet.dart';
import 'package:ignix/ui/trade/bottomsheet/reverse_order_confirm/reverse_order_confirm_bottom_sheet.dart';
import 'package:ignix/ui/trade/bottomsheet/share_position/share_position_bottom_sheet.dart';
import 'package:ignix/ui/trade/bottomsheet/update_position_tp_sl/update_position_tp_sl_bottom_sheet.dart';
import 'package:ignix/ui/trade/dialog/mmr_dialog.dart';
import 'package:ignix/ui/trade/dialog/roi_calculator_dialog.dart';
import 'package:ignix/ui/trade_active_position/bloc/active_position_bloc.dart';
import 'package:ignix/ui/trade_active_position/bloc/active_position_event.dart';
import 'package:ignix/ui/trade_active_position/bloc/active_position_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:keyboard_actions/keyboard_actions.dart';

class TabActivePositionScreen extends StatefulWidget {
  const TabActivePositionScreen({super.key});

  @override
  State<StatefulWidget> createState() => _TabActivePositionScreenState();
}

// Custom input formatter for percentage (1-100 integers only)
class PercentageInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    // Allow empty string
    if (newValue.text.isEmpty) {
      return newValue;
    }

    // Only allow digits
    if (!RegExp(r'^\d+$').hasMatch(newValue.text)) {
      return oldValue;
    }

    // Parse the number
    final number = int.tryParse(newValue.text);
    if (number == null) {
      return oldValue;
    }

    // Check range (1-100)
    if (number < 1 || number > 100) {
      // If number is greater than 100, limit to 100
      if (number > 100) {
        return TextEditingValue(
          text: '100',
          selection: TextSelection.collapsed(offset: 3),
        );
      }
      // If number is 0, keep the old value
      return oldValue;
    }

    return newValue;
  }
}

class _TabActivePositionScreenState extends State<TabActivePositionScreen> with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  // Map to store TextEditingController for each position
  final Map<String, TextEditingController> _textControllers = {};

  // Map to store FocusNode for each position
  final Map<String, FocusNode> _focusNodes = {};

  // Get or create TextEditingController for a position
  TextEditingController _getControllerForPosition(String positionId) {
    if (!_textControllers.containsKey(positionId)) {
      _textControllers[positionId] = TextEditingController();
    }
    return _textControllers[positionId]!;
  }

  // Get or create FocusNode for a position
  FocusNode _getFocusNodeForPosition(String positionId) {
    if (!_focusNodes.containsKey(positionId)) {
      _focusNodes[positionId] = FocusNode();
    }
    return _focusNodes[positionId]!;
  }

  // Clean up text controllers and focus nodes for positions that no longer exist
  void _cleanupUnusedControllersAndFocusNodes(List<PositionItemWrap> currentPositions) {
    // Get current position IDs
    final currentPositionIds =
        currentPositions.map((position) => position.position.id).where((id) => id != null).cast<String>().toSet();

    // Find controllers that are no longer needed
    final controllersToRemove =
        _textControllers.keys.where((positionId) => !currentPositionIds.contains(positionId)).toList();

    // Find focus nodes that are no longer needed
    final focusNodesToRemove =
        _focusNodes.keys.where((positionId) => !currentPositionIds.contains(positionId)).toList();

    // Dispose and remove unused controllers
    for (final positionId in controllersToRemove) {
      _textControllers[positionId]?.dispose();
      _textControllers.remove(positionId);
    }

    // Dispose and remove unused focus nodes
    for (final positionId in focusNodesToRemove) {
      _focusNodes[positionId]?.dispose();
      _focusNodes.remove(positionId);
    }
  }

  @override
  void dispose() {
    // Dispose all text controllers
    for (final controller in _textControllers.values) {
      controller.dispose();
    }
    _textControllers.clear();

    // Dispose all focus nodes
    for (final focusNode in _focusNodes.values) {
      focusNode.dispose();
    }
    _focusNodes.clear();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return BlocListener<ActivePositionBloc, ActivePositionState>(
      listener: (context, state) {
        context.showToast(state.message, extra: state.message?.extra);
      },
      child: BlocBuilder<ActivePositionBloc, ActivePositionState>(
        builder: (context, state) {
          // Clean up text controllers for positions that no longer exist
          _cleanupUnusedControllersAndFocusNodes(state.positions);

          if (state.positions.isEmpty) {
            return SizedBox(
              width: double.infinity,
              height: context.screenHeight / 2,
              child: EmptyDataWidget(
                emptyIcon: context.themeImgStyles.icTradeEmptyActivePosition,
                emptyMessage: context.text.trade_empty_active_position,
              ),
            );
          }

          return ListView.separated(
            itemBuilder: (context, index) {
              return _buildItem(state.positions[index], state.isShowCloseOrderConfirm);
            },
            separatorBuilder: (context, index) {
              return Column(
                children: [
                  UiSizeBox.gapVertical(10.w),
                  Divider(color: context.themeColors.divider, height: 1.w),
                  UiSizeBox.gapVertical(10.w),
                ],
              );
            },
            itemCount: state.positions.length,
          );
        },
      ),
    );
  }

  Widget _buildItem(PositionItemWrap positionItemWrap, bool isShowOrderConfirm) {
    final positionItem = positionItemWrap.position;
    final textController = _getControllerForPosition(positionItem.id!);
    final focusNode = _getFocusNodeForPosition(positionItem.id!);

    // Method to check if a percentage should be highlighted
    bool isPercentageHighlighted(String percentage) {
      final inputText = textController.text.trim();
      if (inputText.isEmpty) return false;

      // Since we only allow integers now, simple string comparison is sufficient
      return inputText == percentage;
    }

    // Method to get button style based on highlight state
    ButtonStyle getPercentageButtonStyle(String percentage) {
      final isHighlighted = isPercentageHighlighted(percentage);
      return ButtonStyle(
        backgroundColor: WidgetStateProperty.resolveWith<Color>(
          (states) {
            if (states.contains(WidgetState.disabled)) {
              return context.themeColors.bgQuickOptionUnselected;
            }
            return isHighlighted
                ? context.themeColors.bgQuickOptionSelected
                : context.themeColors.bgQuickOptionUnselected;
          },
        ),
        elevation: WidgetStateProperty.all(0),
        padding: WidgetStateProperty.all(EdgeInsets.zero),
        shape: WidgetStateProperty.all(
          RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(4.w),
            side: BorderSide(
              color: isHighlighted
                  ? context.themeColors.bgQuickOptionSelectedBorder
                  : context.themeColors.bgQuickOptionUnselectedBorder,
              width: 0.5.w,
            ),
          ),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        // 交易对 / 杠杆 / 保证金类型 / 分享
        Row(
          children: [
            "${positionItem.symbol ?? ""}/${positionItem.coinName ?? ""}"
                .toText2(context.ts.labelValue.sp14.w600.style),
            UiSizeBox.gapHorizontal(8.w),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.w),
              decoration: BoxDecoration(
                color:
                    OrderWayUtils.isLongByType(positionItem.side) ? context.themeColors.main : context.themeColors.red,
                borderRadius: BorderRadius.circular(4.w),
              ),
              alignment: Alignment.center,
              child: "${NumberUtils.round(positionItem.leverage.ifNullOrEmpty("0"), precision: 1)}x"
                  .toText(ColorName.white, 12.sp, fontWeight: FontWeight.w400),
            ),
            UiSizeBox.gapHorizontal(4.w),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.w),
              decoration:
                  BoxDecoration(color: context.themeColors.btnBgCancel, borderRadius: BorderRadius.circular(4.w)),
              alignment: Alignment.center,
              child: PositionTypeUtils.getTextForType(
                context,
                PositionTypeUtils.convert(positionItem.marginType),
              ).toText2(context.ts.label.sp12.w500.style),
            ),
            Spacer(),
            InkWell(
              child: Assets.images_icons_ic_share.svg(
                width: 20.w,
                height: 20.w,
                fit: BoxFit.cover,
                colorFilter: ColorFilter.mode(context.themeColors.icon, BlendMode.srcIn),
              ),
              onTap: () {
                SharePositionBottomSheet.show(
                  context: context,
                  mode: SharePositionMode.activePosition,
                  username: context.read<AccountBloc>().state.accountInfo.userName!,
                  pairId: positionItem.pairId!,
                  pairLogo: positionItem.pairLogo!,
                  coinCode: positionItem.coinCode!,
                  coinLogo: positionItem.coinLogo!,
                  symbol: positionItem.symbol!,
                  coinName: CoinCodeConstants.usdt_name,
                  leverage: positionItem.leverage!,
                  orderWay: positionItem.side!,
                  indexPrice: positionItemWrap.indexPrice,
                  entryPrice: positionItem.holdAv.ifNullOrEmpty("0"),
                  roi: positionItemWrap.roi,
                );
              },
            )
          ],
        ),
        UiSizeBox.gapVertical(10.w),
        // PNL / ROI
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  context.text.trade_active_position_pnl.toText2(context.ts.label.sp10.w500.style),
                  UiSizeBox.gapVertical(8.w),
                  Row(
                    children: [
                      "\$${NumberUtils.formatFixed(positionItemWrap.pnl)}".toText(
                        NumberUtils.isLessThanZero(positionItemWrap.pnl)
                            ? context.themeColors.red
                            : context.themeColors.main,
                        12.sp,
                        fontWeight: FontWeight.w500,
                      ),
                      UiSizeBox.gapHorizontal(6.w),
                      if (FeeModeUtils.isProfitShare(FeeModeUtils.convert(positionItem.feeMode))) ...[
                        InkWell(
                          child: Assets.images_icons_ic_trade_warning.svg(
                            width: 13.w,
                            height: 13.w,
                            fit: BoxFit.cover,
                          ),
                          onTap: () {
                            if (positionItem.coinName.isNullOrEmpty() || positionItem.symbol.isNullOrEmpty()) {
                              return;
                            }

                            RoiCalculatorDialog.show(
                              context,
                              coinName: positionItem.coinName!,
                              symbolName: positionItem.symbol!,
                            );
                          },
                        ),
                      ]
                    ],
                  ),
                ],
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  context.text.trade_active_position_roi.toText2(context.ts.label.sp10.w500.style),
                  UiSizeBox.gapVertical(8.w),
                  "${NumberUtils.formatFixed(positionItemWrap.roi)}%".toText(
                    NumberUtils.isLessThanZero(positionItemWrap.pnl)
                        ? context.themeColors.red
                        : context.themeColors.main,
                    12.sp,
                    fontWeight: FontWeight.w500,
                  )
                ],
              ),
            ),
          ],
        ),
        UiSizeBox.gapVertical(10.w),
        // Size / Collateral / Funding Fee
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  context.text.trade_active_position_size.toText2(context.ts.label.sp10.w500.style),
                  UiSizeBox.gapVertical(8.w),
                  "\$${NumberUtils.formatFixed(positionItem.holdSize)}".toText(
                    context.themeColors.labelValue,
                    12.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ],
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  context.text.trade_active_position_collateral.toText2(context.ts.label.sp10.w500.style),
                  UiSizeBox.gapVertical(8.w),
                  InkWell(
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        positionItem.coinLogo.ifNullOrEmpty("").toImage(width: 20.w, height: 20.w, fit: BoxFit.cover),
                        UiSizeBox.gapHorizontal(4.w),
                        PriceText(
                          positionItem.coinCode,
                          positionItem.im,
                          color: context.themeColors.labelValue,
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w500,
                          priceMode: PriceMode.balance,
                        ),
                        if (PositionTypeUtils.isIsolated(PositionTypeUtils.convert(positionItem.marginType))) ...[
                          UiSizeBox.gapHorizontal(4.w),
                          InkWell(
                            child: Assets.images_icons_ic_edit.svg(
                              width: 16.w,
                              height: 16.w,
                              fit: BoxFit.cover,
                              colorFilter: ColorFilter.mode(context.themeColors.icon, BlendMode.srcIn),
                            ),
                          ),
                        ]
                      ],
                    ),
                    onTap: () {
                      AdjustCollateralBottomSheet.show(context, positionId: positionItem.id);
                    },
                  ),
                ],
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  InkWell(
                    child: context.text.trade_active_position_position_mmr.toText(
                      context.themeColors.label,
                      10.sp,
                      fontWeight: FontWeight.w400,
                      isUnderline: true,
                    ),
                    onTap: () {
                      MmrDialog.show(context);
                    },
                  ),
                  UiSizeBox.gapVertical(8.w),
                  positionItemWrap.positionMmr.ifNullOrEmpty("--").toText(
                        context.themeColors.labelValue,
                        12.sp,
                        fontWeight: FontWeight.w500,
                      ),
                ],
              ),
            ),
          ],
        ),
        UiSizeBox.gapVertical(12.w),
        // Enter Price / Index Price / Liq Price
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  context.text.trade_active_position_entry_price.toText2(context.ts.label.sp10.w500.style),
                  UiSizeBox.gapVertical(8.w),
                  PriceText(
                    positionItem.pairId,
                    positionItem.holdAv,
                    color: context.themeColors.labelValue,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w500,
                    priceMode: PriceMode.price,
                    enablePrecisionOptimization: true,
                  ),
                ],
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  context.text.trade_active_position_index_price.toText2(context.ts.label.sp10.w500.style),
                  UiSizeBox.gapVertical(8.w),
                  PriceText(
                    positionItem.pairId,
                    positionItemWrap.indexPrice,
                    color: context.themeColors.labelValue,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w500,
                    priceMode: PriceMode.price,
                    enablePrecisionOptimization: true,
                  ),
                ],
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  context.text.trade_active_position_liq_price.toText2(context.ts.label.sp10.w500.style),
                  UiSizeBox.gapVertical(8.w),
                  NumberUtils.isZero(positionItem.liqPrice)
                      ? "--".toText2(context.ts.label.sp12.w500.style)
                      : PriceText(
                          positionItem.pairId,
                          positionItem.liqPrice,
                          color: context.themeColors.yellow,
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w500,
                          priceMode: PriceMode.price,
                          enablePrecisionOptimization: true,
                        ),
                ],
              ),
            ),
          ],
        ),
        UiSizeBox.gapVertical(12.w),
        // TP/SL / Reverse / Limit Close
        SizedBox(
          height: 36.w,
          child: Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.zero,
                    backgroundColor: context.themeColors.btnBgCancel,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.w)),
                  ),
                  onPressed: () {
                    UpdatePositionTpSlBottomSheet.show(context, positionId: positionItem.id);
                  },
                  child: context.text.trade_active_position_tpsl.toText2(context.ts.labelValue.sp14.w600.style),
                ),
              ),
              UiSizeBox.gapHorizontal(8.w),
              Expanded(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.zero,
                    backgroundColor: context.themeColors.btnBgCancel,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.w)),
                  ),
                  onPressed: () {
                    final positionId = positionItem.id;
                    if (positionId.isNullOrEmpty()) return;

                    if (isShowOrderConfirm) {
                      ReverseOrderConfirmBottomSheet.show(
                        context: context,
                        positionId: positionId!,
                        positionSize: positionItem.holdSize!,
                      );
                    } else {
                      context.read<ActivePositionBloc>().add(ActivePositionEvent.reverse(positionId!));
                    }
                  },
                  child: context.text.trade_active_position_reverse.toText2(context.ts.labelValue.sp14.w600.style),
                ),
              ),
            ],
          ),
        ),
        UiSizeBox.gapVertical(8.w),
        // Market Close
        SizedBox(
          height: 36.w,
          child: Row(
            children: [
              Expanded(
                flex: 1,
                child: ValueListenableBuilder<TextEditingValue>(
                  valueListenable: textController,
                  builder: (context, value, child) {
                    return ElevatedButton(
                      style: getPercentageButtonStyle("25"),
                      onPressed: () {
                        textController.text = "25";
                      },
                      child: "25%".toText2(context.ts.labelValue.sp12.w500.style),
                    );
                  },
                ),
              ),
              UiSizeBox.gapHorizontal(8.w),
              Expanded(
                flex: 1,
                child: ValueListenableBuilder<TextEditingValue>(
                  valueListenable: textController,
                  builder: (context, value, child) {
                    return ElevatedButton(
                      style: getPercentageButtonStyle("50"),
                      onPressed: () {
                        textController.text = "50";
                      },
                      child: "50%".toText2(context.ts.labelValue.sp12.w500.style),
                    );
                  },
                ),
              ),
              UiSizeBox.gapHorizontal(8.w),
              Expanded(
                flex: 1,
                child: ValueListenableBuilder<TextEditingValue>(
                  valueListenable: textController,
                  builder: (context, value, child) {
                    return ElevatedButton(
                      style: getPercentageButtonStyle("75"),
                      onPressed: () {
                        textController.text = "75";
                      },
                      child: "75%".toText2(context.ts.labelValue.sp12.w500.style),
                    );
                  },
                ),
              ),
              UiSizeBox.gapHorizontal(8.w),
              Expanded(
                flex: 1,
                child: ValueListenableBuilder<TextEditingValue>(
                  valueListenable: textController,
                  builder: (context, value, child) {
                    return ElevatedButton(
                      style: getPercentageButtonStyle("100"),
                      onPressed: () {
                        textController.text = "100";
                      },
                      child: "100%".toText2(context.ts.labelValue.sp12.w500.style),
                    );
                  },
                ),
              ),
              UiSizeBox.gapHorizontal(8.w),
              Expanded(
                flex: 2,
                child: KeyboardActions(
                  config: KeyboardActionsConfig(
                    keyboardActionsPlatform: KeyboardActionsPlatform.ALL,
                    keyboardBarColor: ColorName.white,
                    nextFocus: false,
                    actions: [
                      KeyboardActionsItem(
                        focusNode: focusNode,
                        displayActionBar: true,
                        displayArrows: false,
                        displayDoneButton: false,
                        toolbarButtons: [
                          (node) {
                            return GestureDetector(
                              onTap: () => node.unfocus(),
                              child: Padding(
                                padding: EdgeInsets.all(8.0),
                                child: context.text.keyboard_toolbar_done.toText(ColorName.black, 16.sp),
                              ),
                            );
                          }
                        ],
                      ),
                    ],
                  ),
                  child: SizedBox(
                    height: 36.w,
                    child: Center(
                      child: TextField(
                        controller: textController,
                        focusNode: focusNode,
                        style: UiText.textStyle(context.themeColors.labelValue, 12.sp, fontWeight: FontWeight.w500),
                        keyboardType: TextInputType.number,
                        maxLines: 1,
                        inputFormatters: [
                          PercentageInputFormatter(),
                        ],
                        decoration: InputDecoration(
                          contentPadding: EdgeInsets.only(left: 8.w),
                          fillColor: Colors.transparent,
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: context.themeColors.btnBgCancel, width: 1.w),
                            borderRadius: BorderRadius.circular(8.w),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: context.themeColors.main, width: 1.w),
                            borderRadius: BorderRadius.circular(8.w),
                          ),
                          hintText: context.text.trade_active_position_market_close_hint,
                          hintStyle: UiText.textStyle(context.themeColors.label, 12.sp, fontWeight: FontWeight.w500),
                          suffixIcon: Padding(
                            padding: EdgeInsets.only(right: 8.w),
                            child: "%".toText(context.themeColors.labelValue, 12.sp, fontWeight: FontWeight.w500),
                          ),
                          suffixIconConstraints: BoxConstraints(minWidth: 0, minHeight: 0),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              UiSizeBox.gapHorizontal(8.w),
              Expanded(
                flex: 2,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.zero,
                    backgroundColor: context.themeColors.red,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4.w)),
                  ),
                  onPressed: positionItemWrap.isExecuting
                      ? null
                      : () {
                          // Get percentage from text field, default to 100% if empty
                          String percentage = textController.text.trim();
                          if (percentage.isEmpty) {
                            percentage = "100";
                          }

                          final closePositionSize =
                              NumberUtils.multiply(positionItem.holdSize!, NumberUtils.divide(percentage, "100"));

                          if (isShowOrderConfirm) {
                            CloseOrderConfirmBottomSheet.show(
                              context: context,
                              positionId: positionItem.id!,
                              targetPositionSize: closePositionSize,
                              orderType: OrderType.market,
                            );
                          } else {
                            // Trigger close event with percentage
                            context.read<ActivePositionBloc>().add(
                                  ActivePositionEvent.close(
                                    positionItem,
                                    closePositionSize: closePositionSize,
                                  ),
                                );
                          }
                        },
                  child: context.text.trade_active_position_market_close
                      .toText2(context.ts.btnConfirmText.sp12.w600.style),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
