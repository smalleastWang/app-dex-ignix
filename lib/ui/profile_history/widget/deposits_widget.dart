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

class DepositsWidget extends StatefulWidget {
  const DepositsWidget({super.key});

  @override
  State<StatefulWidget> createState() => _DepositsState();
}

class _DepositsState extends State<DepositsWidget> with TickerProviderStateMixin {

  @override
  void initState() {
    BlocProvider.of<ProfileHistoryBloc>(context).add(ProfileHistoryEvent.getAssetsRecord(action: AssetsRecordType.deposit));
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async {
        BlocProvider.of<ProfileHistoryBloc>(context).add(ProfileHistoryEvent.getAssetsRecord(action: AssetsRecordType.deposit));
        // await context.read<ProfileHistoryBloc>().stream.firstWhere((state) => !state.hasLoadingDeposits);
      },
      child: BlocSelector<ProfileHistoryBloc, ProfileHistoryState, bool>(
        selector: (state) => state.hasLoadingDeposits,
        builder: (context, hasLoadingDeposits) {
          return hasLoadingDeposits
              ? UiLoadingWidget(isFont: true)
              : BlocSelector<ProfileHistoryBloc, ProfileHistoryState, List<AssetsRecordItem>>(
                  selector: (state) => state.deposits,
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
