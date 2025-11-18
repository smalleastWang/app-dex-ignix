import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/domain/user/entities/user_assets.dart';
import 'package:ignix/ui/common/shared/ui_data_table.dart';
import 'package:ignix/ui/common/shared/ui_loading.dart';
import 'package:ignix/ui/settings/bloc/account_bloc.dart';
import 'package:ignix/ui/settings/bloc/account_event.dart';
import 'package:ignix/ui/settings/bloc/account_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AssetsWidget extends StatefulWidget {
  const AssetsWidget({super.key});

  @override
  State<StatefulWidget> createState() => _FooterState();
}

class _FooterState extends State<AssetsWidget> with TickerProviderStateMixin {
  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async {
        context.read<AccountBloc>().add(AccountEvent.refreshUserAssets());
      },
      child: BlocSelector<AccountBloc, AccountState, bool>(
        selector: (state) => state.hasLoadingUserAssets,
        builder: (context, hasLoadingUserAssets) {
          return hasLoadingUserAssets
              ? UiLoadingWidget(isFont: true)
              : BlocSelector<AccountBloc, AccountState, UserAssets>(
            selector: (state) => state.userAssets,
            builder: (context, value) {
              return UiDataTable.dataTable2(
                context,
                [
                  context.text.coin_name,
                  context.text.amount_usd_value,
                ],
                value.list ?? [],
              );
            },
          );
        },
      ),
    );
  }

}
