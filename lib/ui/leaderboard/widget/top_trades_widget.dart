import 'package:iginx/core/extensions/context_ext.dart';
import 'package:iginx/domain/public/entities/public_rank_position_item.dart';
import 'package:iginx/domain/public/usecase/get_rank_position_use_case.dart';
import 'package:iginx/ui/common/shared/ui_data_table.dart';
import 'package:iginx/ui/common/shared/ui_data_table_detail.dart';
import 'package:iginx/ui/common/shared/ui_loading.dart';
import 'package:iginx/ui/leaderboard/bloc/leaderboard_bloc.dart';
import 'package:iginx/ui/leaderboard/bloc/leaderboard_event.dart';
import 'package:iginx/ui/leaderboard/bloc/leaderboard_state.dart';
import 'package:iginx/ui/settings_network_line/bloc/network_line_bloc.dart';
import 'package:iginx/ui/settings_network_line/bloc/network_line_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'top_rank_widget.dart';

class TopTradesWidget extends StatefulWidget {
  final String dateRang;
  final String orderBy;

  const TopTradesWidget({
    super.key,
    required this.dateRang,
    required this.orderBy,
  });

  @override
  State<StatefulWidget> createState() {
    return _TopTradesWidget();
  }
}

class _TopTradesWidget extends State<TopTradesWidget> with TickerProviderStateMixin {
  void reloadAllData() {
    context.read<LeaderboardBloc>().add(
          LeaderboardEvent.getPublicRankPosition(
            params: RankPositionParams(dateRang: widget.dateRang, orderBy: widget.orderBy),
            force: true,
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<NetworkLineBloc, NetworkLineState>(
      listener: (context, state) {
        reloadAllData();
      },
      listenWhen: (previous, current) {
        return previous.index != current.index;
      },
      child: RefreshIndicator(
        onRefresh: () async {
          reloadAllData();
        },
        child: BlocSelector<LeaderboardBloc, LeaderboardState, bool>(
          selector: (state) => widget.dateRang == "1D"
              ? state.hasLoadingRankPositionListWith1D
              : widget.dateRang == "7D"
                  ? state.hasLoadingRankPositionListWith7D
                  : widget.dateRang == "1M"
                      ? state.hasLoadingRankPositionListWith1M
                      : state.hasLoadingRankPositionList,
          builder: (context, hasLoadingRankPositionList) {
            return hasLoadingRankPositionList
                ? UiLoadingWidget(isFont: true)
                : BlocSelector<LeaderboardBloc, LeaderboardState, List<PublicRankPositionItem>>(
                    selector: (state) => widget.dateRang == "1D"
                        ? state.rankPositionListWith1D
                        : widget.dateRang == "7D"
                            ? state.rankPositionListWith7D
                            : widget.dateRang == "1M"
                                ? state.rankPositionListWith1M
                                : state.rankPositionList,
                    builder: (context, rows) {
                      return UiDataTable.dataTable2(
                        context,
                        [
                          context.text.stats_rank,
                          context.text.stats_user,
                          context.text.trade_symbol,
                          "${context.text.stats_pnl}\$ / ${context.text.stats_roi}%",
                        ],
                        rows,
                        widths: [
                          context.show4Width - 50.w,
                          context.show4Width + 25.w,
                          context.show4Width + 10.w,
                          context.show4Width + 15.w,
                        ],
                        isHiddenHead: true,
                        skipNum: 3,
                        rowBuilder: (BuildContext context, _, int row) => row == 0
                            ? TopRankWidget(
                                items: rows.take(3).toList(),
                                onTapItem: (index, item) => alert(index, item),
                              )
                            : null,
                        onRowTap: (index, item) => alert(index, item),
                      );
                    },
                  );
          },
        ),
      ),
    );
  }

  Future<void> alert(int index, PublicRankPositionItem item) async {
    UiDataTableDetail.show(
      context,
      "${context.text.stats_top_trades} ${context.text.details}",
      item,
      index,
      [
        context.text.stats_rank,
        context.text.stats_user,
        context.text.stats_leverage,
        context.text.trade_symbol,
        context.text.stats_max_open_interest,
        context.text.stats_avg_entry_price,
        context.text.stats_avg_exit_price,
        context.text.stats_realized_pnl,
        context.text.stats_realized_roi,
      ],
    );
  }
}
