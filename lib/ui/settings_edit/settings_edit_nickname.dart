import 'package:ignix/core/di/injection_locator.dart';
import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/ui/common/shared/ui_button.dart';
import 'package:ignix/ui/common/shared/ui_show_modal_bottom_sheet.dart';
import 'package:ignix/ui/common/shared/ui_size_box.dart';
import 'package:ignix/ui/common/widgets/text_field_with_tips.dart';
import 'package:ignix/ui/common/widgets/tip_widget.dart';
import 'package:ignix/ui/settings/bloc/account_bloc.dart';
import 'package:ignix/ui/settings/bloc/settings_bloc.dart';
import 'package:ignix/ui/settings/bloc/settings_event.dart';
import 'package:ignix/ui/settings/bloc/settings_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class SettingsEditNicknameSheet {
  final _currentNicknameController = TextEditingController();
  final _controller = TextEditingController();

  static void showEditNickname(BuildContext context) {
    return SettingsEditNicknameSheet()._showEditNickname(context);
  }

  void _showEditNickname(BuildContext context) {
    return UiShowModalBottomSheet.show(
      context,
      height: 460.w,
      title: context.text.settings_edit_nickname,
      centerWidget: BlocProvider.value(
        value: context.read<SettingsBloc>()..add(SettingsEvent.initialUserName()),
        child: _buildHeaderOfInfo(context),
      ),
      bottomWidget: BlocProvider.value(
        value: context.read<SettingsBloc>(),
        child: _bulidBottomOfBtn(context),
      ),
    );
  }

  Widget _buildHeaderOfInfo(BuildContext context) {
    return BlocBuilder<SettingsBloc, SettingsState>(
      builder: (context, state) {
        _currentNicknameController.text = getIt<AccountBloc>().state.accountInfo.userName ?? "";
        return Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextFieldWithTips(
              isEnable: false,
              controller: _currentNicknameController,
              topTips: context.text.settings_current_nickname,
              topTipsColor: context.colorScheme.onPrimary,
              hintText: context.text.settings_current_nickname,
              bottomErrorTips: state.invalidUserNameMessage,
              inputType: TextInputType.text,
              textHeight: 42.w,
              onChange: (_) {},
            ),
            UiSizeBox.gapVertical(16.w),
            TextFieldWithTips(
              controller: _controller,
              topTips: context.text.settings_new_nickname,
              topTipsColor: context.colorScheme.onPrimary,
              hintText: context.text.settings_edit_nickname_info,
              bottomErrorTips: state.invalidUserNameMessage,
              inputType: TextInputType.text,
              textHeight: 42.w,
              onChange: (value) {
                context.read<SettingsBloc>().add(
                      SettingsEvent.validateUserName(
                        userName: _controller.text,
                        emptyUserNameMessage: context.text.text_field_empty(context.text.settings_nickname),
                        invalidUserNameMessage: context.text.settings_edit_nickname_error,
                      ),
                    );
              },
            ),
            UiSizeBox.gapVertical(16.w),
            TipWidget(tip: context.text.settings_edit_nickname_error),
          ],
        );
      },
    );
  }

  Widget _bulidBottomOfBtn(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: UiButton.btnOfStyle1(
            context,
            title: context.text.settings_cancel,
            fontColor: context.colorScheme.onPrimary,
            backgroundColor: context.colorScheme.secondary,
            onPressed: () => context.pop(),
          ),
        ),
        UiSizeBox.gapHorizontal(16.w),
        Expanded(
          child: BlocBuilder<SettingsBloc, SettingsState>(
            builder: (context, state) {
              return UiButton.btnOfStyle1(
                context,
                title: context.text.settings_edit_nickname_confirm,
                onPressed: state.isFormValid
                    ? () {
                        FocusScope.of(context).unfocus();
                        context
                            .read<SettingsBloc>()
                            .add(SettingsEvent.editUserName(_controller.text, context, context.read<AccountBloc>()));
                      }
                    : null,
              );
            },
          ),
        ),
      ],
    );
  }
}
