import 'package:ignix/domain/user/entities/account_info.dart';
import 'package:ignix/generated/colors.gen.dart';
import 'package:ignix/ui/common/shared/ui_text.dart';
import 'package:ignix/ui/settings/bloc/account_bloc.dart';
import 'package:ignix/ui/settings/bloc/account_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HeaderWidget extends StatelessWidget {
  const HeaderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 30.w,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.max,
        children: [
          // Assets.images_icons_ic_setting_face.svg(
          //   width: 28.w,
          //   height: 28.w,
          // ),
          // UiSizeBox.gapHorizontal(12.w),
          BlocSelector<AccountBloc, AccountState, AccountInfo>(
            selector: (state) => state.accountInfo,
            builder: (context, value) {
              return UiText.text(
                value.userName ?? "",
                ColorName.white,
                14.sp,
                fontWeight: FontWeight.w500,
              );
            },
          ),
        ],
      ),
    );
  }
}
