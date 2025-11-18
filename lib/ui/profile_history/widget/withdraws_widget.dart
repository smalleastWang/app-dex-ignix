import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/domain/user/entities/assets_record_item.dart';
import 'package:ignix/domain/user/entities/assets_record_type.dart';
import 'package:ignix/ui/common/shared/ui_data_table.dart';
import 'package:ignix/ui/common/shared/ui_loading.dart';
import 'package:ignix/ui/profile_history/bloc/profile_history_bloc.dart';
import 'package:ignix/ui/profile_history/bloc/profile_history_event.dart';
import 'package:ignix/ui/profile_history/bloc/profile_history_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class WithdrawsWidget extends StatefulWidget {
  const WithdrawsWidget({super.key});

  @override
  State<StatefulWidget> createState() => _WithdrawsState();
}

class _WithdrawsState extends State<WithdrawsWidget> with TickerProviderStateMixin {
  @override
  void initState() {
    BlocProvider.of<ProfileHistoryBloc>(context).add(ProfileHistoryEvent.getAssetsRecord(action: AssetsRecordType.withdraw));
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async {
        BlocProvider.of<ProfileHistoryBloc>(context).add(ProfileHistoryEvent.getAssetsRecord(action: AssetsRecordType.withdraw));
        // await context.read<ProfileHistoryBloc>().stream.firstWhere((state) => !state.hasLoadingWithdraws);
      },
      child: BlocSelector<ProfileHistoryBloc, ProfileHistoryState, bool>(
        selector: (state) => state.hasLoadingWithdraws,
        builder: (context, hasLoadingWithdraws) {
          return hasLoadingWithdraws
              ? UiLoadingWidget(isFont: true)
              : BlocSelector<ProfileHistoryBloc, ProfileHistoryState, List<AssetsRecordItem>>(
                  selector: (state) => state.withdraws,
                  builder: (context, rows) {
                    return UiDataTable.dataTable2(
                      context,
                      [
                        context.text.profile_history_coin,
                        context.text.profile_amount,
                      ],
                      rows,
                    );
                  },
                );
        },
      ),
    );
  }
}
