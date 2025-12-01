import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/domain/user/entities/rebate_info_item.dart';
import 'package:ignix/ui/common/shared/ui_card.dart';
import 'package:ignix/ui/common/shared/ui_size_box.dart';
import 'package:ignix/ui/common/shared/ui_text.dart';
import 'package:ignix/ui/common/utils/string_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ignix/ui/common/widgets/sub_title_widget.dart';
import 'package:ignix/ui/common/widgets/title_widget.dart';

import '../bloc/referrals_bloc.dart';
import '../bloc/referrals_state.dart';

class CenterWidget extends StatefulWidget {
  const CenterWidget({super.key});

  @override
  State<StatefulWidget> createState() {
    return _CenterState();
  }
}

class _CenterState extends State<CenterWidget> {
  @override
  Widget build(BuildContext context) {

    return BlocSelector<ReferralsBloc, ReferralsState, RebateInfoItem>(
      selector: (state) => state.rebateInfo,
      builder: (context, value) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SubTitleWidget(title: context.text.referrals_my_invite_data),
            UiCard.card(
              context,
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  _bulidRowWithItem(
                    context,
                    title: context.text.referrals_total_rebates,
                    content: "${value.totalRebate ?? ''}".formatted2,
                  ),
                  UiSizeBox.gapVertical(12.w),
                  _bulidRowWithItem(
                    context,
                    title: context.text.referrals_today_rebates,
                    content: "${value.todayRebate ?? "--"}",
                  ),
                  UiSizeBox.gapVertical(12.w),
                  _bulidRowWithItem(
                    context,
                    title: context.text.referrals_direct_indirect,
                    content: '${value.invitedTraders} / ${value.intervalInvited}',
                  ),
                  UiSizeBox.gapVertical(12.w),
                  _bulidRowWithItem(
                    context,
                    title: "${context.text.fee_mode_pnl}/${context.text.referrals_flat_fee_referral_rete}",
                    content: "${value.profitSharing  ?? "--"} / ${value.fixedRebateRate ?? "--"}",
                  ),
                  
                  UiSizeBox.gapVertical(12.w),
                  _bulidRowWithItem(
                    context,
                    title: context.text.referrals_total_flat_fee,
                    content: '${value.totalFee ?? "--"}',
                  ),
                  UiSizeBox.gapVertical(12.w),
                  _bulidRowWithItem(
                    context,
                    title: context.text.referrals_total_winnings,
                    content: '${value.totalProfit ?? "--"}',
                  ),
                ],
              )
            ),
            UiSizeBox.gapVertical(12.w),
            SubTitleWidget(title: context.text.referrals_my_points_data),
            UiCard.card(
              context,
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  _bulidRowWithItem(
                    context,
                    title: context.text.referrals_total_rebates,
                    content: "${value.totalRebate ?? ''}".formatted2,
                  ),
                  UiSizeBox.gapVertical(12.w),
                  _bulidRowWithItem(
                    context,
                    title: context.text.referrals_today_rebates,
                    content: "${value.todayRebate ?? "--"}",
                  ),
                  UiSizeBox.gapVertical(12.w),
                  _bulidRowWithItem(
                    context,
                    title: context.text.referrals_direct_indirect,
                    content: '${value.invitedTraders} / ${value.intervalInvited}',
                  ),
                  UiSizeBox.gapVertical(12.w),
                  _bulidRowWithItem(
                    context,
                    title: "${context.text.fee_mode_pnl}/${context.text.referrals_flat_fee_referral_rete}",
                    content: "${value.profitSharing  ?? "--"} / ${value.fixedRebateRate ?? "--"}",
                  ),
                ],
              )
            ),
          ]
        );
      }
    );
  }

  Widget _bulidRowWithItem(
    BuildContext context, {
    required String title,
    required String content,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      mainAxisSize: MainAxisSize.max,
      children: [
        UiText.text(
          title,
          context.colorScheme.onSecondary,
          10.sp,
          fontWeight: FontWeight.w500,
          height: 1.3.w,
        ),
        UiText.text(
          content,
          context.colorScheme.onPrimary,
          12.sp,
          fontWeight: FontWeight.w600,
          height: 1.3.w,
        ),
      ],
    );
  }
}
