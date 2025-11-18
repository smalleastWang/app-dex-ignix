import 'package:ignix/core/constants.dart';
import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/core/extensions/image_ext.dart';
import 'package:ignix/core/extensions/string_ext.dart';
import 'package:ignix/core/utils/number_utils.dart';
import 'package:ignix/generated/assets.gen.dart';
import 'package:ignix/ui/common/shared/ui_bottom_sheet.dart';
import 'package:ignix/ui/common/shared/ui_size_box.dart';
import 'package:ignix/ui/common/widgets/number_text_field/number_input_formatters.dart';
import 'package:ignix/ui/common/widgets/search_field_widget.dart';
import 'package:ignix/ui/trade/bloc/trade_bloc.dart';
import 'package:ignix/ui/trade/bloc/trade_event.dart';
import 'package:ignix/ui/trade/bloc/trade_state.dart';
import 'package:ignix/ui/trade/dialog/vochers_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CollateralSelectorBottomSheet extends StatefulWidget {
  static void show(BuildContext context) {
    UiBottomSheet.showBottomSheet<TradeCollateralListItem?>(
      context: context,
      title: context.text.trade_select_collateral,
      child: BlocProvider.value(
        value: context.read<TradeBloc>(),
        child: CollateralSelectorBottomSheet(),
      ),
    );
  }

  const CollateralSelectorBottomSheet({super.key});

  @override
  State<StatefulWidget> createState() => _CollateralSelectorBottomSheetState();
}

class _CollateralSelectorBottomSheetState extends State<CollateralSelectorBottomSheet> {
  @override
  void initState() {
    final pairId = context.read<TradeBloc>().state.uiNeedShowParams?.pairInfo?.pairId;
    if (!pairId.isNullOrEmpty()) {
      context.read<TradeBloc>().add(TradeEvent.updateCollateral(pairId!));
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TradeBloc, TradeState>(
      builder: (context, state) {
        return Column(
          children: [
            Expanded(
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      context.text.trade_collateral_selector_coin_name
                          .toText(context.colorScheme.onSecondary, 10.sp, fontWeight: FontWeight.w500),
                      context.text.trade_collateral_selector_amount_usd_value
                          .toText(context.colorScheme.onSecondary, 10.sp, fontWeight: FontWeight.w500),
                    ],
                  ),
                  Expanded(
                    child: ListView.separated(
                      itemBuilder: (context, index) {
                        return _buildCollateralItem(state.uiNeedShowParams?.collateralInfo?.collateralList?[index]);
                      },
                      separatorBuilder: (context, index) {
                        return Divider(color: context.themeColors.line, height: 0.5.w);
                      },
                      itemCount: state.uiNeedShowParams?.collateralInfo?.collateralList?.length ?? 0,
                    ),
                  )
                ],
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildCollateralItem(TradeCollateralListItem? collateral) {
    return InkWell(
      child: SizedBox(
        height: 56.w,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            (collateral?.tokenLogo ?? "").toImage(width: 24.w, height: 24.w),
            UiSizeBox.gapHorizontal(6.w),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    (collateral?.tokenName).toText2(context.ts.labelValue.sp12.w600.style),
                    if (collateral?.coinCode == CoinCodeConstants.usdtVouchersCoinCode ||
                        collateral?.coinCode == CoinCodeConstants.usdtTrialBonusCoinCode) ...[
                      UiSizeBox.gapHorizontal(4.w),
                      InkWell(
                        onTap: () {
                          final isVouchers = collateral?.coinCode == CoinCodeConstants.usdtVouchersCoinCode;
                          final title = isVouchers
                              ? context.text.trade_collateral_selector_vouchers_tip_title
                              : context.text.trade_collateral_selector_trial_bonus_tip_title;
                          final desc = isVouchers
                              ? context.text.trade_collateral_selector_vouchers_tip_desc
                              : context.text.trade_collateral_selector_trial_bonus_tip_desc;
                          VochersDialog.show(context, title: title, desc: desc);
                        },
                        child: Assets.images_icons_ic_trade_warning.svg(width: 13.w, height: 13.w),
                      ),
                    ],
                  ],
                ),
                UiSizeBox.gapVertical(4.w),
                (collateral?.tokenFullName ?? "--").toText(
                  context.colorScheme.onSecondary,
                  10.w,
                  fontWeight: FontWeight.w500,
                ),
              ],
            ),
            Spacer(),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                (NumberUtils.isZero(collateral?.balance ?? "0")
                        ? "--"
                        : NumberInputFormatter.formatValueSimple(
                            NumberUtils.formatFixed(
                              collateral?.balance ?? "0",
                              precision: 2,
                            ),
                            NumberInputType.positive,
                          ))
                    .toText(context.colorScheme.onSecondary, 12.sp, fontWeight: FontWeight.w600),
                UiSizeBox.gapVertical(4.w),
                (NumberUtils.isZero(collateral?.balanceOfU ?? "0")
                        ? "--"
                        : "\$${NumberInputFormatter.formatValueSimple(
                            NumberUtils.formatFixed(
                              collateral?.balanceOfU ?? "0",
                              precision: 2,
                            ),
                            NumberInputType.positive,
                          )}")
                    .toText(context.colorScheme.onSecondary, 10.sp, fontWeight: FontWeight.w500),
              ],
            )
          ],
        ),
      ),
      onTap: () {
        if (NumberUtils.isZero(collateral?.balance ?? "0")) {
          return;
        }
        context.read<TradeBloc>().add(TradeEvent.updateCollateralCoin(collateral!));
        Navigator.of(context).pop();
      },
    );
  }
}
