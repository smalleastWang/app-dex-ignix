import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/domain/user/entities/campaign_conf.dart';
import 'package:ignix/domain/user/entities/campaign_user.dart';
import 'package:ignix/generated/assets.gen.dart';
import 'package:ignix/generated/colors.gen.dart' show ColorName;
import 'package:ignix/ui/campaign/bloc/campaign_bloc.dart';
import 'package:ignix/ui/campaign/bloc/campaign_state.dart';
import 'package:ignix/ui/common/shared/ui_size_box.dart';
import 'package:ignix/ui/common/shared/ui_text.dart';
import 'package:ignix/ui/common/utils/string_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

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
    return BlocBuilder<CampaignBloc, CampaignState>(
      builder: (context, state) {
        return Visibility(
          visible: !state.hasLoading,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              UiText.text(
                context.text.adv_my_tasks,
                ColorName.white,
                14.sp,
                fontWeight: FontWeight.w600,
                height: 1.3,
              ),
              UiSizeBox.gapVertical(12.w),
              _row(
                index: 1,
                conf: state.conf,
                user: state.user,
              ),
              UiSizeBox.gapVertical(12.w),
              _row(
                index: 2,
                conf: state.conf,
                user: state.user,
              ),
              UiSizeBox.gapVertical(12.w),
              _row(
                index: 3,
                conf: state.conf,
                user: state.user,
              ),
              UiSizeBox.gapVertical(12.w),
              _row(
                index: 4,
                conf: state.conf,
                user: state.user,
              ),
              UiSizeBox.gapVertical(12.w),
              _row(
                index: 5,
                conf: state.conf,
                user: state.user,
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _row({
    required int index,
    required CampaignConf conf,
    required CampaignUser user,
  }) {
    Stages? proStage = conf.stages?.getStage(index - 1);
    Stages? stage = conf.stages?.getStage(index);

    int userStage = user.stage ?? 0;

    double userDeposit = user.deposit.toDouble;
    double stageDeposit = stage?.deposit.toDouble ?? 0.0;

    double userVolume = user.tradeSize.toDouble;
    double stageVolume = stage?.trade?.amount.toDouble ?? 0;

    final voucherAmount = ((stage?.voucherAmount.toDouble ?? 0.0) - (proStage?.voucherAmount.toDouble ?? 0.0)).toInt();

    final percentDeposit = (userDeposit / stageDeposit);
    final percentVolume = stageVolume > 0 ? userVolume / stageVolume : 0.0;

    String? title;
    if (index == 1) {
      title = context.text.adv_task("${stageDeposit.toInt()}".formatted, "$voucherAmount".formatted);
    }
    else if (index == 2) {
      title = context.text.adv_task_2("${stageDeposit.toInt()}".formatted, "$voucherAmount".formatted);
    }
    else if (index > 2) {
      title = context.text.adv_task_3("${stageDeposit.toInt()}".formatted, "${stageVolume.toInt()}".formatted, "$voucherAmount".formatted);
    }



    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(16.w)),
        border: Border.fromBorderSide(
          BorderSide(
            color: ColorName.ff242424,
            width: 1.w,
          ),
        ),
      ),
      child: LayoutBuilder(
        builder: (BuildContext b, BoxConstraints boxConstraints) {
          return Column(
            children: [
              UiSizeBox.gapVertical(6.w),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  UiText.text(
                    "$index.",
                    ColorName.white,
                    14.sp,
                    fontWeight: FontWeight.w500,
                    height: 1.2,
                  ),
                  UiSizeBox.gapHorizontal(10.w),
                  SizedBox(
                    width: boxConstraints.maxWidth - 25.w,
                    child: UiText.text(
                      title ?? "",
                      ColorName.white,
                      14.sp,
                      fontWeight: FontWeight.w500,
                      height: 1.2,
                      maxLines: 3,
                      textAlign: TextAlign.start,
                    ),
                  ),
                ],
              ),

              // Distributed
              if (userStage >= index) ...[
                UiSizeBox.gapVertical(12.w),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    UiText.text(
                      context.text.adv_distributed,
                      ColorName.white,
                      12.sp,
                      fontWeight: FontWeight.w500,
                      height: 1.2,
                    ),
                    Spacer(),
                    Assets.images_icons_ic_selected.svg(
                      width: 16.w,
                      height: 16.w,
                    ),
                    UiSizeBox.gapHorizontal(6.w),
                    UiText.text(
                      "${ "$voucherAmount".formatted } ${context.text.trade_usdt}",
                      ColorName.main,
                      12.sp,
                      fontWeight: FontWeight.w500,
                      height: 1.2,
                    ),
                  ],
                ),
              ],

              // Pending Completion...
              if (userStage < index) ...[
                UiSizeBox.gapVertical(12.w),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    UiText.text(
                      context.text.adv_pending_completion,
                      ColorName.white,
                      12.sp,
                      fontWeight: FontWeight.w500,
                      height: 1.2,
                    ),
                    UiText.text(
                      "${ "$voucherAmount".formatted } ${context.text.trade_usdt}",
                      ColorName.white,
                      12.sp,
                      fontWeight: FontWeight.w500,
                      height: 1.2,
                    ),
                  ],
                ),
              ],

              // Progress (Deposit):
              if (stage != null) ...[
                UiSizeBox.gapVertical(12.w),
                ClipRRect(
                  borderRadius: BorderRadius.circular(4.w),
                  child: LinearProgressIndicator(
                    value: percentDeposit,
                    backgroundColor: ColorName.ff242424,
                    valueColor: AlwaysStoppedAnimation<Color>(ColorName.main),
                    minHeight: 8.w,
                  ),
                ),
                UiSizeBox.gapVertical(12.w),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    UiText.text(
                      context.text.adv_progress_deposit,
                      ColorName.ffb1b5c3,
                      12.sp,
                      fontWeight: FontWeight.w500,
                      height: 1.2,
                    ),
                    UiText.text(
                      "${user.deposit.formatted}/${stage.deposit.formatted} (${"$percentDeposit".formattedOfPercent0})",
                      ColorName.white,
                      12.sp,
                      fontWeight: FontWeight.w500,
                      height: 1.2,
                    ),
                  ],
                ),
              ],

              // Progress (Volume):
              if (stageVolume > 0 && stage != null) ...[
                UiSizeBox.gapVertical(12.w),
                ClipRRect(
                  borderRadius: BorderRadius.circular(4.w),
                  child: LinearProgressIndicator(
                    value: percentVolume,
                    backgroundColor: ColorName.ff242424,
                    valueColor: AlwaysStoppedAnimation<Color>(ColorName.fffc631e),
                    minHeight: 8.w,
                  ),
                ),
                UiSizeBox.gapVertical(12.w),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    UiText.text(
                      context.text.adv_progress_volume,
                      ColorName.ffb1b5c3,
                      12.sp,
                      fontWeight: FontWeight.w500,
                      height: 1.2,
                    ),
                    UiText.text(
                      "${user.tradeSize.formatted} / ${stage.trade?.amount.formatted ?? ""} (${"$percentVolume".formattedOfPercent0})",
                      ColorName.white,
                      12.sp,
                      fontWeight: FontWeight.w500,
                      height: 1.2,
                    ),
                  ],
                ),
              ],
            ],
          );
        },
      ),
    );
  }
}
