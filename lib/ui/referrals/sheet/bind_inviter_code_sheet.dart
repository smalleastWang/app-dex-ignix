import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/ui/common/shared/ui_button.dart';
import 'package:ignix/ui/common/shared/ui_show_modal_bottom_sheet.dart';
import 'package:ignix/ui/common/shared/ui_size_box.dart';
import 'package:ignix/ui/common/widgets/text_field_with_tips.dart';
import 'package:ignix/ui/common/widgets/tip_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../bloc/referrals_bloc.dart';
import '../bloc/referrals_event.dart';
import '../bloc/referrals_state.dart';

class BindInviterCodeSheet {
  final _controller = TextEditingController();

  static void show(BuildContext context) {
    return BindInviterCodeSheet()._show(context);
  }

  void _show(BuildContext context) {
    return UiShowModalBottomSheet.show(
      context,
      title: "${context.text.referrals_sheet_bind} ${context.text.referrals_sheet_your_inviter_code}",
      centerWidget: BlocProvider.value(
        value: context.read<ReferralsBloc>()..add(ReferralsEvent.initialReferralCode()),
        child: _buildHeaderOfInfo(context),
      ),
      bottomWidget: BlocProvider.value(
        value: context.read<ReferralsBloc>(),
        child: _bulidBottomOfBtn(context),
      ),
      height: 360.w,
    );
  }

  Widget _buildHeaderOfInfo(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        BlocBuilder<ReferralsBloc, ReferralsState>(
          builder: (context, state) {
            return TextFieldWithTips(
              controller: _controller,
              topTips: context.text.referrals_sheet_your_inviter_code,
              topTipsColor: context.colorScheme.onSecondary,
              hintText: context.text.text_field_please_enter_your(context.text.referrals_sheet_referral_code),
              bottomErrorTips: state.invalidetReferralCodeMessage,
              inputType: TextInputType.text,
              textHeight: 42.w,
              onChange: (value) {
                context.read<ReferralsBloc>().add(
                      ReferralsEvent.validateReferralCode(
                        referralCode: _controller.text,
                        emptyReferralCodeMessage: context.text.text_field_empty(context.text.referrals_sheet_referral_code),
                        invalidReferralCodeMessage: context.text.text_field_invalid(context.text.referrals_sheet_referral_code),
                      ),
                    );
              },
            );
          },
        ),
        UiSizeBox.gapVertical(16.w),
        TipWidget(tip: context.text.referrals_sheet_info),
      ],
    );
  }

  Widget _bulidBottomOfBtn(BuildContext context) {
    return BlocBuilder<ReferralsBloc, ReferralsState>(
      builder: (context, state) {
        return UiButton.btnOfStyle1(
          context,
          title: context.text.referrals_sheet_bind,
          height: 42.w,
          onPressed: state.isFormValid
              ? () {
                  FocusScope.of(context).unfocus();
                  context.read<ReferralsBloc>().add(ReferralsEvent.setReferralCode(code: _controller.text, context: context));
                }
              : null,
        );
      },
    );
  }
}
