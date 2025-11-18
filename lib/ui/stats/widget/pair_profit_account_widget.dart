import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/domain/public/entities/pair_profit_item.dart';
import 'package:ignix/ui/common/shared/ui_data_table.dart';
import 'package:ignix/ui/common/shared/ui_loading.dart';
import 'package:ignix/ui/common/shared/ui_size_box.dart';
import 'package:ignix/ui/settings_network_line/bloc/network_line_bloc.dart';
import 'package:ignix/ui/settings_network_line/bloc/network_line_state.dart';
import 'package:ignix/ui/stats/bloc/stats_bloc.dart';
import 'package:ignix/ui/stats/bloc/stats_event.dart';
import 'package:ignix/ui/stats/bloc/stats_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'ui_card_for_stats_widget.dart';

class PairProfitAccountWidget extends StatefulWidget {
  const PairProfitAccountWidget({super.key});

  @override
  State<StatefulWidget> createState() {
    return _TopReferrers();
  }
}

class _TopReferrers extends State<PairProfitAccountWidget> with TickerProviderStateMixin {
  @override
  Widget build(BuildContext context) {
    return BlocListener<NetworkLineBloc, NetworkLineState>(
      listener: (context, state) {
        context.read<StatsBloc>().add(StatsEvent.getAccountPairProfitStats());
      },
      listenWhen: (previous, current) {
        return previous.index != current.index;
      },
      child: Column(
        children: [
          UiSizeBox.gapVertical(16.w),
          Expanded(
            child: RefreshIndicator(
              onRefresh: () async {
                context.read<StatsBloc>().add(StatsEvent.getAccountPairProfitStats());
              },
              child: BlocSelector<StatsBloc, StatsState, bool>(
                selector: (state) => state.hasLoadingPairsProfitAccount,
                builder: (context, hasLoadingPairsProfitAccount) {
                  return hasLoadingPairsProfitAccount
                      ? UiLoadingWidget(isFont: true)
                      : BlocSelector<StatsBloc, StatsState, List<PairProfitItem>>(
                          selector: (state) => state.pairProfitAccountList,
                          builder: (context, rows) {
                            return UiDataTable.dataTable2(
                              context,
                              [context.text.stats_pair],
                              rows,
                              isHiddenHead: true,
                              rowBuilder: (BuildContext context, _, int row) => UiCardForStatsWidget(item: rows[row]),
                            );
                          },
                        );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
