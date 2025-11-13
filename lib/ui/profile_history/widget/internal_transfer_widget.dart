import 'package:iginx/core/extensions/context_ext.dart';
import 'package:iginx/domain/user/entities/assets_record_by_actions_item.dart';
import 'package:iginx/domain/user/entities/assets_record_type.dart';
import 'package:iginx/ui/common/shared/ui_data_table.dart';
import 'package:iginx/ui/common/shared/ui_loading.dart';
import 'package:iginx/ui/profile_history/bloc/profile_history_bloc.dart';
import 'package:iginx/ui/profile_history/bloc/profile_history_event.dart';
import 'package:iginx/ui/profile_history/bloc/profile_history_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class InternalTransferWidget extends StatefulWidget {
  final AssetsRecordType assetsRecordType;

  const InternalTransferWidget({super.key, required this.assetsRecordType});

  @override
  State<StatefulWidget> createState() {
    return _InternalDeposits();
  }
}

class _InternalDeposits extends State<InternalTransferWidget> with TickerProviderStateMixin {
  @override
  void initState() {
    BlocProvider.of<ProfileHistoryBloc>(context).add(GetAssetRecordByActions(type: widget.assetsRecordType));
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async {
        BlocProvider.of<ProfileHistoryBloc>(context).add(GetAssetRecordByActions(type: widget.assetsRecordType));
      },
      child: BlocSelector<ProfileHistoryBloc, ProfileHistoryState, bool>(
        selector: (state) => widget.assetsRecordType == AssetsRecordType.internalDeposit
            ? state.hasLoadingInternalDeposits
            : state.hasLoadingInternalWithdraws,
        builder: (context, hasLoadingInternalDeposits) {
          return hasLoadingInternalDeposits
              ? UiLoadingWidget(isFont: true)
              : BlocSelector<ProfileHistoryBloc, ProfileHistoryState, List<AssetsRecordByActionsItem>>(
                  selector: (state) => widget.assetsRecordType == AssetsRecordType.internalDeposit
                      ? state.internalDeposits
                      : state.internalWithdraws,
                  builder: (context, rows) {
                    return UiDataTable.dataTable2(
                      context,
                      [
                        context.text.profile_history_user,
                        context.text.profile_history_coin,
                        context.text.profile_amount,
                      ],
                      rows,
                      widths: [
                        context.show3Width + 10.w,
                        context.show3Width - 10.w,
                        context.show3Width,
                      ],
                    );
                  },
                );
        },
      ),
    );
  }
}
