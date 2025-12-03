import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/domain/user/entities/rebate_list_item.dart';
import 'package:ignix/domain/user/entities/rebate_list_item_v3.dart';
import 'package:ignix/ui/common/shared/ui_data_table.dart';
import 'package:ignix/ui/common/shared/ui_loading.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/referrals_bloc.dart';
import '../bloc/referrals_event.dart';
import '../bloc/referrals_state.dart';
import 'ui_card_for_rebates_widget.dart';

class RebatesHistoryWidget extends StatefulWidget {
  const RebatesHistoryWidget({super.key});

  @override
  State<StatefulWidget> createState() {
    return _RebatesHistory();
  }
}

class _RebatesHistory extends State<RebatesHistoryWidget> with TickerProviderStateMixin {
  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async {
        context.read<ReferralsBloc>().add(ReferralsEvent.getRebateHistory());
        await context.read<ReferralsBloc>().stream.firstWhere((state) => !state.hasLoadingRebate);
      },
      child: BlocSelector<ReferralsBloc, ReferralsState, bool>(
        selector: (state) => state.hasLoadingRebate,
        builder: (context, hasLoadingRebate) {
          return hasLoadingRebate
              ? UiLoadingWidget(isFont: true)
              : BlocSelector<ReferralsBloc, ReferralsState, List<RebateListItemV3>>(
                  selector: (state) => state.rebateList,
                  builder: (context, rows) {
                    return UiDataTable.dataTable2(
                      context,
                      [context.text.referrals_user_id],
                      rows,
                      isHiddenHead: true,
                      rowBuilder: (BuildContext context, _, int row) => UiCardForRebatesWidget(item: rows[row]),
                    );
                  },
                );
        },
      ),
    );
  }
}
