import 'package:iginx/core/extensions/context_ext.dart';
import 'package:iginx/domain/transfer/req/transfer_action_type.dart';
import 'package:iginx/domain/user/entities/user_assets.dart';
import 'package:iginx/ui/common/shared/ui_button.dart';
import 'package:iginx/ui/common/shared/ui_data_table.dart';
import 'package:iginx/ui/common/shared/ui_show_modal_bottom_sheet.dart';
import 'package:iginx/ui/common/shared/ui_size_box.dart';
import 'package:iginx/ui/routes/app_routes.dart';
import 'package:iginx/ui/settings/bloc/account_bloc.dart';
import 'package:iginx/ui/settings/bloc/account_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class DiscoverHoldingCoinsSheet {
  DiscoverHoldingCoinsSheet();

  static void show(BuildContext context) {
    return DiscoverHoldingCoinsSheet()._show(context);
  }

  void _show(BuildContext context) {
    return UiShowModalBottomSheet.show(
      context,
      height: 450.w,
      title: context.text.discover_holding_coins,
      centerWidget: BlocProvider.value(
        value: context.read<AccountBloc>(),
        child: BlocSelector<AccountBloc, AccountState, UserAssets>(
          selector: (state) => state.userAssets,
          builder: (context, value) {
            List<String> columns = [
              context.text.coin_name,
              context.text.amount_usd_value,
            ];

            return SizedBox(
              height: 266.w,
              child: UiDataTable.dataTable2(
                context,
                columns,
                value.list ?? [],
              ),
            );
          },
        ),
      ),
      bottomWidget: _bulidBottomOfBtn(context),
    );
  }

  Widget _bulidBottomOfBtn(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: UiButton.btnOfStyle1(
            context,
            title: context.text.discover_back,
            fontColor: context.colorScheme.onPrimary,
            backgroundColor: context.colorScheme.secondary,
            onPressed: () => context.pop(),
          ),
        ),
        UiSizeBox.gapHorizontal(16.w),
        Expanded(
          child: UiButton.btnOfStyle1(
            context,
            title: context.text.deposit,
            onPressed: () {
              context.pop();
              ProfileSearchScreenRoute(type: TransferActionType.deposit).push(context);
            },
          ),
        ),
      ],
    );
  }
}
