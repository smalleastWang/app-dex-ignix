import 'package:ignix/core/constants.dart';
import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/core/extensions/image_ext.dart';
import 'package:ignix/core/extensions/string_ext.dart';
import 'package:ignix/core/utils/number_utils.dart';
import 'package:ignix/generated/assets.gen.dart';
import 'package:ignix/ui/common/shared/ui_bottom_sheet.dart';
import 'package:ignix/ui/common/shared/ui_size_box.dart';
import 'package:ignix/ui/common/widgets/leverage_seek_bar.dart';
import 'package:ignix/ui/common/widgets/number_text_field/number_text_field_widget.dart';
import 'package:ignix/ui/trade/bloc/trade_bloc.dart';
import 'package:ignix/ui/trade/bloc/trade_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AdjustLeverageBottomSheet extends StatefulWidget {
  static Future<String?> show(BuildContext context, String currentLeverage) {
    return UiBottomSheet.showBottomSheet<String?>(
      context: context,
      title: context.text.trade_adjust_leverage,
      child: BlocProvider<TradeBloc>.value(
        value: context.read<TradeBloc>(),
        child: AdjustLeverageBottomSheet(currentLeverage: currentLeverage),
      ),
      fixedHeight: 390.w,
    );
  }

  final String currentLeverage;

  const AdjustLeverageBottomSheet({super.key, required this.currentLeverage});

  @override
  State<StatefulWidget> createState() => _AdjustLeverageBottomSheetState();
}

class _AdjustLeverageBottomSheetState extends State<AdjustLeverageBottomSheet> {
  final TextEditingController leverageTextController = TextEditingController();
  final FocusNode _adjustLeverageFocusNode = FocusNode();

  String _currentLeverage = TradeConfigConstants.defaultLeverage;

  @override
  void initState() {
    _currentLeverage = widget.currentLeverage.toString();
    leverageTextController.text = _currentLeverage;

    super.initState();
  }

  @override
  void dispose() {
    leverageTextController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TradeBloc, TradeState>(
      builder: (BuildContext context, TradeState? state) {
        return Column(
          children: [
            Column(
              children: [
                Row(
                  children: [
                    (state?.uiNeedShowParams?.pairInfo?.baseTokenLogo)
                        .toImage(width: 24.w, height: 24.w, fit: BoxFit.cover, isCircle: true),
                    UiSizeBox.gapHorizontal(8.w),
                    "${state?.uiNeedShowParams?.pairInfo?.baseToken ?? "--"}/${state?.uiNeedShowParams?.pairInfo?.quoteToken ?? "--"}"
                        .toText2(context.ts.labelValue.sp14.w600.style),
                    Spacer(),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 7.w),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(4.w),
                        border: Border.all(color: context.themeColors.tradePanelOptionsBorder, width: 0.5.w),
                      ),
                      child:
                          "${context.text.trade_adjust_leverage_max}: ${NumberUtils.formatThousandSeparator(((state?.uiNeedShowParams?.pairInfo?.pairConfig?.maxLeverage?.toString().ifNullOrZero(
                                    TradeConfigConstants.defaultLeverage,
                                  ))!), decimalDigits: 0)}x"
                              .toText2(context.ts.labelValue.sp12.w500.style),
                    ),
                  ],
                ),
                UiSizeBox.gapVertical(12.w),
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          color: context.themeColors.bgTextField,
                          borderRadius: BorderRadius.all(Radius.circular(8.w)),
                        ),
                        height: 36.w,
                        padding: EdgeInsets.symmetric(horizontal: 16.w),
                        alignment: Alignment.center,
                        child: NumberTextFieldWidget(
                          focusNode: _adjustLeverageFocusNode,
                          controller: leverageTextController,
                          hintText: context.text.trade_adjust_leverage_hint_text_leverage,
                          suffix: "x".toText2(context.ts.label.sp12.w600.style),
                          onChanged: (value) {
                            if (NumberUtils.compareStringNumbers(value,
                                    state?.uiNeedShowParams?.pairInfo?.pairConfig?.maxLeverage.toString() ?? "1") ==
                                CompareResult.greater) {
                              setState(() {
                                _currentLeverage =
                                    state?.uiNeedShowParams?.pairInfo?.pairConfig?.maxLeverage.toString() ?? "1";
                                leverageTextController.text = _currentLeverage;
                              });
                            } else {
                              setState(() {
                                _currentLeverage = value;
                                leverageTextController.text = _currentLeverage;
                              });
                            }
                          },
                        ),
                      ),
                    ),
                    UiSizeBox.gapHorizontal(12.w),
                    InkWell(
                      borderRadius: BorderRadius.circular(8.w),
                      child: Container(
                        height: 36.w,
                        width: 89.w,
                        decoration: BoxDecoration(
                          color: context.themeColors.btnBgTradeClear,
                          borderRadius: BorderRadius.circular(8.w),
                        ),
                        alignment: Alignment.center,
                        child: context.text.trade_adjust_leverage_clear
                            .toText2(context.ts.btnTextTradeClear.sp14.w600.style),
                      ),
                      onTap: () {
                        setState(() {
                          _currentLeverage = "";
                          leverageTextController.text = "";
                        });
                      },
                    )
                  ],
                ),
                UiSizeBox.gapVertical(12.w),
                LeverageSeekBar(
                  minValue: 1,
                  maxValue: state?.uiNeedShowParams?.pairInfo?.pairConfig?.maxLeverage ??
                      int.parse(TradeConfigConstants.defaultLeverage),
                  value: int.tryParse(_currentLeverage) ?? 1,
                  onChanged: (newValue) {
                    setState(() {
                      _currentLeverage = newValue.toInt().toString();
                      leverageTextController.text = _currentLeverage;
                    });
                  },
                ),
                UiSizeBox.gapVertical(12.w),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildQuickOption(context, 50, state),
                    _buildQuickOption(context, 100, state),
                    _buildQuickOption(context, 500, state),
                    _buildQuickOption(context, 1000, state),
                  ],
                ),
              ],
            ),
            if (NumberUtils.compareStringNumbers(_currentLeverage, "500") != CompareResult.less) ...[
              UiSizeBox.gapVertical(12.w),
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(12.w)),
                    border: Border.all(
                      color: context.themeColors.bgTipsBorder,
                      width: 1.w,
                    ),
                    color: context.themeColors.bgTips,
                  ),
                  padding: EdgeInsets.all(12.w),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Assets.images_icons_ic_warring.svg(
                        width: 16.w,
                        height: 16.w,
                        colorFilter: ColorFilter.mode(context.themeColors.tipsIcon, BlendMode.srcIn),
                      ),
                      UiSizeBox.gapHorizontal(4.w),
                      Expanded(
                        child: context.text.trade_adjust_leverage_tips.toText2(
                          context.ts.tipsText.sp10.w500.style,
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ] else ...[
              UiSizeBox.gapVertical(12.w),
              Spacer()
            ],
            UiSizeBox.gapVertical(16.w),
            SizedBox(
              height: 36.w,
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: context.themeColors.btnBgConfirm,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.w)),
                ),
                onPressed: _currentLeverage.isNotEmpty &&
                        NumberUtils.compareStringNumbers(_currentLeverage, "1") != CompareResult.less
                    ? () => Navigator.of(context).pop(_currentLeverage)
                    : null,
                child: context.text.trade_adjust_leverage_confirm.toText2(context.ts.btnConfirmText.sp14.w600.style),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildQuickOption(BuildContext context, int targetLeverage, TradeState? state) {
    return SizedBox(
      width: 80.w,
      height: 36.w,
      child: ElevatedButton(
        style: ButtonStyle(
          backgroundColor: WidgetStateProperty.resolveWith<Color>(
            (states) {
              if (states.contains(WidgetState.disabled)) {
                return context.themeColors.bgQuickOptionUnselected;
              }
              return _currentLeverage == targetLeverage.toString()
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
                color: _currentLeverage == targetLeverage.toString()
                    ? context.themeColors.bgQuickOptionSelectedBorder
                    : context.themeColors.bgQuickOptionUnselectedBorder,
                width: 0.5.w,
              ),
            ),
          ),
        ),
        onPressed: (state?.uiNeedShowParams?.pairInfo?.pairConfig?.maxLeverage ?? 0) >= targetLeverage
            ? () => _changeToTargetLeverageFromQuickOption(state, targetLeverage)
            : null,
        child: "${targetLeverage}x".toText2(
          _currentLeverage == targetLeverage.toString()
              ? context.ts.quickOptionSelectedText.sp12.w500.style
              : context.ts.quickOptionUnselectedText.sp12.w500.style,
        ),
      ),
    );
  }

  void _changeToTargetLeverageFromQuickOption(TradeState? state, int value) {
    final maxLeverage = int.tryParse(
          state?.uiNeedShowParams?.pairInfo?.pairConfig?.maxLeverage?.toString() ??
              TradeConfigConstants.defaultLeverage,
        ) ??
        0;
    if (maxLeverage >= value) {
      setState(() {
        _currentLeverage = value.toString();
        leverageTextController.text = _currentLeverage;
      });
    }
  }
}
