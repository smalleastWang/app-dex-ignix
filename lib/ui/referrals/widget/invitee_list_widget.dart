import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/domain/user/entities/invitee_list_item.dart';
import 'package:ignix/domain/user/entities/invitee_list_item_v3.dart';
import 'package:ignix/ui/common/shared/ui_data_table.dart';
import 'package:ignix/ui/common/shared/ui_loading.dart';
import 'package:ignix/ui/referrals/widget/ui_card_for_invitee_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/referrals_bloc.dart';
import '../bloc/referrals_event.dart';
import '../bloc/referrals_state.dart';

class InviteeListWidget extends StatefulWidget {
  const InviteeListWidget({super.key});

  @override
  State<StatefulWidget> createState() {
    return _InviteeList();
  }
}

class _InviteeList extends State<InviteeListWidget> with TickerProviderStateMixin {
  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async {
        context.read<ReferralsBloc>().add(ReferralsEvent.getInviteeList());
        // await context.read<ReferralsBloc>().stream.firstWhere((state) => !state.hasLoadingInvitee);
      },
      child: BlocSelector<ReferralsBloc, ReferralsState, bool>(
        selector: (state) => state.hasLoadingInvitee,
        builder: (context, hasLoadingInvitee) {
          return hasLoadingInvitee
              ? UiLoadingWidget(isFont: true)
              : BlocSelector<ReferralsBloc, ReferralsState, List<InviteeListItemV3>>(
                  selector: (state) => state.inviteeList,
                  builder: (context, rows) {
                    return UiDataTable.dataTable2(
                      context,
                      [context.text.referrals_user_id],
                      rows,
                      isHiddenHead: true,
                      rowBuilder: (BuildContext context, _, int row) => UiCardForInviteeWidget(item: rows[row]),
                    );
                  },
                );
        },
      ),
    );
  }
}
