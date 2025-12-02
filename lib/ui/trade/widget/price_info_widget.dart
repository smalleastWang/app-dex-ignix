import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/core/extensions/string_ext.dart';
import 'package:ignix/core/utils/number_utils.dart';
import 'package:ignix/generated/colors.gen.dart';
import 'package:ignix/ui/common/shared/ui_size_box.dart';
import 'package:ignix/ui/common/utils/string_utils.dart';
import 'package:ignix/ui/common/widgets/hourly_countdown.dart';
import 'package:ignix/ui/common/widgets/number_color_text.dart';
import 'package:ignix/ui/common/widgets/price_text.dart';
import 'package:ignix/ui/trade/bloc/trade_bloc.dart';
import 'package:ignix/ui/trade/bloc/trade_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PriceInfoWidget extends StatefulWidget {
  const PriceInfoWidget({super.key});

  @override
  State<StatefulWidget> createState() => _PriceInfoWidgetState();
}

class _PriceInfoWidgetState extends State<PriceInfoWidget> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TradeBloc, TradeState>(
      builder: (BuildContext context, TradeState state) {
        String changePercentage = state.uiNeedShowParams?.pairInfo?.tradePairPrice?.changePercentage ?? "";
        if (changePercentage.isNotEmpty) {
          changePercentage = NumberUtils.formatFixed(
            NumberUtils.multiply(changePercentage, "100"),
            precision: 2,
          );
        }
        return Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.w),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 3,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    PriceText(
                      state.uiNeedShowParams?.pairInfo?.pairId,
                      state.uiNeedShowParams?.pairInfo?.tradePairPrice?.price,
                      fontWeight: FontWeight.w600,
                      fontSize: 24.sp,
                      priceMode: PriceMode.price,
                      enablePrecisionOptimization: true,
                      textAlign: TextAlign.start,
                    ),
                    UiSizeBox.gapVertical(12.w),
                    NumberColorText(
                      changePercentage,
                      context.ts.priceUp.sp10.w600.style,
                      context.ts.priceDown.sp10.w600.style,
                      context.ts.labelValue.sp10.w500.style,
                      suffix: "%",
                    ),
                  ],
                ),
              ),
              Expanded(
                flex: 2,
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        context.text.trade_price_info_24h_volume.toText2(context.ts.label.sp10.w500.style),
                        (state.uiNeedShowParams?.pairInfo?.tradePairPrice?.volume24.ifNullOrEmptyToElse(
                          defaultValue: "--",
                          elseValue: "\$${NumberUtils.simplifyNumber(
                            state.uiNeedShowParams?.pairInfo?.tradePairPrice?.volume24,
                          )}",
                        )).toText2(context.ts.labelValue.sp10.w600.style),
                      ],
                    ),
                    UiSizeBox.gapVertical(8.w),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        context.text.trade_price_info_funding.toText2(context.ts.label.sp10.w500.style),
                        (state.uiNeedShowParams?.pairInfo?.tradePairPrice?.fundingFeeRate.ifNullOrEmptyToElse(
                                defaultValue: "--",
                                elseValue: "${NumberUtils.formatFixed(
                                  NumberUtils.multiply(
                                    state.uiNeedShowParams?.pairInfo?.tradePairPrice?.fundingFeeRate ?? "0",
                                    "100",
                                  ),
                                  precision: 4,
                                )}%"))
                            .toText2(context.ts.priceUp.sp10.w600.style),
                      ],
                    ),
                    UiSizeBox.gapVertical(8.w),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        context.text.trade_price_info_countdown.toText2(context.ts.label.sp10.w500.style),
                        HourlyCountdown(
                          color: context.themeColors.labelValue,
                          fontSize: 10.sp,
                          fontWeight: FontWeight.w600,
                        )
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
