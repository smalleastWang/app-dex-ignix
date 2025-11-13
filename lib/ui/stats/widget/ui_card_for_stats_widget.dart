import 'package:iginx/core/di/injection_locator.dart';
import 'package:iginx/core/extensions/context_ext.dart';
import 'package:iginx/core/extensions/image_ext.dart';
import 'package:iginx/domain/pool/entities/pair_list_item.dart';
import 'package:iginx/domain/public/entities/pair_profit_item.dart';
import 'package:iginx/service/pair_service.dart';
import 'package:iginx/ui/common/shared/ui_button.dart';
import 'package:iginx/ui/common/shared/ui_size_box.dart';
import 'package:iginx/ui/common/shared/ui_text.dart';
import 'package:iginx/ui/common/utils/string_utils.dart';
import 'package:iginx/ui/common/widgets/price_text.dart';
import 'package:iginx/ui/trade/bloc/innovation/innovation_bloc.dart';
import 'package:iginx/ui/trade/bloc/innovation/innovation_event.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class UiCardForStatsWidget extends StatelessWidget {
  final PairProfitItem item;

  const UiCardForStatsWidget({
    super.key,
    required this.item,
  });

  @override
  Widget build(BuildContext context) {
    final PairListItem? config = getIt<PairService>().queryByPairId(item.pairId ?? "");

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.w),
        border: Border.all(
          color: context.colorScheme.secondary,
          width: 1.w,
        ),
      ),
      margin: EdgeInsets.only(bottom: 16.w),
      padding: EdgeInsets.only(left: 14.w, right: 14.w, top: 12.w, bottom: 12.w),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              if (item.pairLogo != null) ...[
                item.pairLogo!.toImage(
                  width: 24.w,
                  height: 24.w,
                  borderRadius: 12.w,
                ),
                UiSizeBox.gapHorizontal(4.w),
              ],
              UiText.text(
                (config?.quoteToken ?? "").isNotEmpty ? "${item.symbol}/${config?.quoteToken ?? ""}" : item.symbol ?? "",
                context.colorScheme.onPrimary,
                14.sp,
                fontWeight: FontWeight.w600,
              ),
              Spacer(),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  UiText.text(
                    context.text.stats_fee_savings,
                    context.colorScheme.onPrimary,
                    10.sp,
                    fontWeight: FontWeight.w500,
                  ),
                  UiSizeBox.gapVertical(6.w),
                  PriceText(
                    item.pairId ?? "",
                    item.feeSaved,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    needDollarSymbol: true,
                    color: context.colorScheme.primary,
                  )
                ],
              ),
            ],
          ),
          UiSizeBox.gapVertical(16.w),
          Divider(color: context.colorScheme.secondary, height: 1.w),
          UiSizeBox.gapVertical(16.w),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              _bulidWithInfo(
                  context, context.text.stats_total_trading_volume, item.totalSize, CrossAxisAlignment.start),
              _bulidWithInfo(
                  context, context.text.stats_total_profit_share, item.shareProfit, CrossAxisAlignment.start),
              _bulidWithInfo(context, context.text.stats_effective_fee_rate, item.feeRate.formattedOfFeeRate,
                  CrossAxisAlignment.end),
            ],
          ),
          UiSizeBox.gapVertical(16.w),
          UiButton.btnOfStyle1(
            context,
            fontSize: 12.sp,
            onPressed: () => context.read<InnovationBloc>().add(InnovationEvent.initialize(pairId: item.pairId ?? "", context: context)),
            title: context.text.stats_trade,
          ),
        ],
      ),
    );
  }

  Widget _bulidWithInfo(BuildContext context, String title, String? content, CrossAxisAlignment? crossAxisAlignment) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: crossAxisAlignment ?? CrossAxisAlignment.start,
      children: [
        UiText.text(
          title,
          context.colorScheme.onPrimary,
          10.sp,
          fontWeight: FontWeight.w500,
        ),
        UiSizeBox.gapVertical(6.w),
        PriceText(
          item.pairId ?? "",
          content,
          fontSize: 12.sp,
          fontWeight: FontWeight.w600,
          needDollarSymbol: true,
          color: context.colorScheme.onPrimary,
        ),
      ],
    );
  }
}
