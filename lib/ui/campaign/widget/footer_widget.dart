import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/generated/colors.gen.dart';
import 'package:ignix/ui/common/shared/ui_size_box.dart';
import 'package:ignix/ui/common/shared/ui_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class FooterWidget extends StatefulWidget {
  const FooterWidget({super.key});

  @override
  State<StatefulWidget> createState() => _FooterState();
}

class _FooterState extends State<FooterWidget> with TickerProviderStateMixin {
  late final TabController _tabController = TabController(length: 2, vsync: this);

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext b, BoxConstraints boxConstraints) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            UiText.text(
              context.text.adv_reward_terms,
              ColorName.white,
              14.sp,
              fontWeight: FontWeight.w600,
              height: 1.3,
            ),
            UiSizeBox.gapVertical(12.w),
            _row(
              index: 1,
              title: context.text.adv_eligibility,
              info: context.text.adv_eligibility_info,
              width: boxConstraints.maxWidth,
              isLineFeed: false,
            ),
            _row(
              index: 2,
              title: context.text.adv_trial_funds_distribution,
              info: context.text.adv_trial_funds_distribution_info,
              width: boxConstraints.maxWidth,
            ),
            _row(
              index: 3,
              title: context.text.adv_valid_trading_volume_definition,
              info: context.text.adv_valid_trading_volume_definition_info,
              info2: context.text.adv_valid_trading_volume_definition_info_2,
              width: boxConstraints.maxWidth,
              isInfoDot: true,
            ),
            _row(
              index: 4,
              title: context.text.adv_trial_funds_usage,
              info: context.text.adv_trial_funds_usage_info_1,
              info2: context.text.adv_trial_funds_usage_info_2,
              info3: context.text.adv_trial_funds_usage_info_3,
              info4: context.text.adv_trial_funds_usage_info_4,
              width: boxConstraints.maxWidth,
              isInfoDot: true,
            ),
          ],
        );
      },
    );
  }

  Widget _row({
    required int index,
    required String title,
    required String info,
    String? info2,
    String? info3,
    String? info4,
    double? width,
    bool isLineFeed = true,
    bool isInfoDot = false,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        UiText.text(
          "$index.",
          ColorName.white,
          12.sp,
          fontWeight: FontWeight.w500,
          height: 1.3,
        ),
        UiSizeBox.gapHorizontal(10.w),
        SizedBox(
          width: (width ?? 25.w) - 25.w,
          child: Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: title,
                  style: UiText.textStyle(
                    ColorName.white,
                    12.sp,
                    fontWeight: FontWeight.w500,
                    height: 1.5,
                  ),
                ),
                TextSpan(
                  text: "${isLineFeed ? "\n" : ""}${isInfoDot ? "\u2022 " : ""}$info",
                  style: UiText.textStyle(
                    ColorName.ffb1b5c3,
                    12.sp,
                    fontWeight: FontWeight.w500,
                    height: 1.5,
                  ),
                ),
                if (info2 != null)
                  TextSpan(
                    text: "${isLineFeed ? "\n" : ""}${isInfoDot ? "\u2022 " : ""}$info2",
                    style: UiText.textStyle(
                      ColorName.ffb1b5c3,
                      12.sp,
                      fontWeight: FontWeight.w500,
                      height: 1.5,
                    ),
                  ),
                if (info3 != null)
                  TextSpan(
                    text: "\n    $info3",
                    style: UiText.textStyle(
                      ColorName.ffb1b5c3,
                      12.sp,
                      fontWeight: FontWeight.w500,
                      height: 1.5,
                    ),
                  ),
                if (info4 != null)
                  TextSpan(
                    text: "\n    $info4",
                    style: UiText.textStyle(
                      ColorName.ffb1b5c3,
                      12.sp,
                      fontWeight: FontWeight.w500,
                      height: 1.5,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
