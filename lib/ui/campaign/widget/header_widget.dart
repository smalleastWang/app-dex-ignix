import 'package:iginx/core/extensions/context_ext.dart';
import 'package:iginx/domain/user/entities/campaign_conf.dart';
import 'package:iginx/generated/assets.gen.dart';
import 'package:iginx/generated/colors.gen.dart' show ColorName;
import 'package:iginx/ui/campaign/bloc/campaign_bloc.dart';
import 'package:iginx/ui/campaign/bloc/campaign_state.dart';
import 'package:iginx/ui/common/shared/ui_text.dart';
import 'package:iginx/ui/common/utils/string_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HeaderWidget extends StatelessWidget {
  const HeaderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocSelector<CampaignBloc, CampaignState, CampaignConf>(
      selector: (state) => state.conf,
      builder: (context, conf) {
        return Container(
          width: double.infinity,
          height: (context.screenWidth - 23.w) * 100.0 / 358.0,
          padding: EdgeInsets.all(16.w),
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage(Assets.images_icons_bg_adv_png.path),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              UiText.text(
                context.text.adv_surf_rewards_campagin,
                ColorName.white,
                20.sp,
                fontWeight: FontWeight.w500,
              ),
              UiText.text(
                context.text.adv_surf_rewards_campagin_info(conf.lastVoucherAmount.formatted),
                ColorName.ff929292,
                14.sp,
                fontWeight: FontWeight.w400,
                textAlign: TextAlign.start,
                maxLines: 2,
                height: 1.3,
              ),
            ],
          ),
        );
      },
    );
  }
}
