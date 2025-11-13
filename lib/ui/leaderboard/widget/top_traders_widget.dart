import 'package:iginx/core/extensions/context_ext.dart';
import 'package:iginx/domain/public/entities/public_rank_account_item.dart';
import 'package:iginx/domain/public/usecase/get_rank_account_use_case.dart';
import 'package:iginx/ui/common/shared/ui_data_table.dart';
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

class TopTradersWidget extends StatefulWidget {
  final String dateRang;
  final String orderBy;

  const TopTradersWidget({
    super.key,
    required this.dateRang,
    required this.orderBy,
  });

  @override
  State<StatefulWidget> createState() {
    return _TopTraders();
  }
}

class _TopTraders extends State<TopTradersWidget> with TickerProviderStateMixin {

  void reloadAllData() {
    context.read<LeaderboardBloc>().add(
          LeaderboardEvent.getPublicRankAccount(
            params: RankAccountParams(dateRang: widget.dateRang, orderBy: widget.orderBy),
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
              ? state.hasLoadingRankAccountWith1D
              : widget.dateRang == "7D"
                  ? state.hasLoadingRankAccountWith7D
                  : widget.dateRang == "1M"
                      ? state.hasLoadingRankAccountWith1M
                      : state.hasLoadingRankAccount,
          builder: (context, hasLoadingRankAccount) {
            return hasLoadingRankAccount
                ? UiLoadingWidget(isFont: true)
                : BlocSelector<LeaderboardBloc, LeaderboardState, List<PublicRankAccountItem>>(
                    selector: (state) => widget.dateRang == "1D"
                        ? state.rankAccountListWith1D
                        : widget.dateRang == "7D"
                            ? state.rankAccountListWith7D
                            : widget.dateRang == "1M"
                                ? state.rankAccountListWith1M
                                : state.rankAccountList,

                    builder: (context, rows) {
                      return UiDataTable.dataTable2(
                        context,
                        [
                          context.text.stats_rank,
                          context.text.stats_user,
                          context.text.stats_pnl,
                        ],
                        rows,
                        widths: [
                        context.show3Width - 80.w,
                        context.show3Width + 20,
                        context.show3Width + 60.w,
                        ],
                        isHiddenHead: true,
                        skipNum: 3,
                        rowBuilder: (BuildContext context, _, int row) =>
                        row == 0 ? TopRankWidget(items: rows.take(3).toList()) : null,
                      );
                    },
                  );
          },
        ),
      ),
    );
  }
}
