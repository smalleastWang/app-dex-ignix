import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/domain/public/entities/public_rank_rebate_item.dart';
import 'package:ignix/ui/common/shared/ui_data_table.dart';
import 'package:ignix/ui/common/shared/ui_loading.dart';
import 'package:ignix/ui/common/shared/ui_size_box.dart';
import 'package:ignix/ui/common/shared/ui_text.dart';
import 'package:ignix/ui/leaderboard/widget/top_rank_widget.dart';
import 'package:ignix/ui/leaderboard/bloc/leaderboard_bloc.dart';
import 'package:ignix/ui/leaderboard/bloc/leaderboard_event.dart';
import 'package:ignix/ui/leaderboard/bloc/leaderboard_state.dart';
import 'package:ignix/ui/settings_network_line/bloc/network_line_bloc.dart';
import 'package:ignix/ui/settings_network_line/bloc/network_line_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TopReferrersWidget extends StatefulWidget {
  const TopReferrersWidget({super.key});

  @override
  State<StatefulWidget> createState() {
    return _TopReferrers();
  }
}

class _TopReferrers extends State<TopReferrersWidget> with TickerProviderStateMixin {
  @override
  void initState() {
    context.read<LeaderboardBloc>().add(LeaderboardEvent.getPublicRankRebate());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<NetworkLineBloc, NetworkLineState>(
      listener: (context, state) {
        context.read<LeaderboardBloc>().add(LeaderboardEvent.getPublicRankRebate());
      },
      listenWhen: (previous, current) {
        return previous.index != current.index;
      },
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              context.themeImgStyles.tipSvg.svg(
                width: 16.w,
                height: 16.w,
              ),
              UiSizeBox.gapHorizontal(4.w),
              UiText.text(
                context.text.stats_data_updated_every_mins("10"),
                context.colorScheme.onSecondary,
                10.sp,
                fontWeight: FontWeight.w500,
              ),
            ],
          ),
          UiSizeBox.gapVertical(16.w),
          Expanded(
            child: RefreshIndicator(
              onRefresh: () async {
                context.read<LeaderboardBloc>().add(LeaderboardEvent.getPublicRankRebate());
                // await context.read<LeaderboardBloc>().stream.firstWhere((state) => !state.hasLoadingRankRebateList);
              },
              child: BlocSelector<LeaderboardBloc, LeaderboardState, bool>(
                selector: (state) => state.hasLoadingRankRebateList,
                builder: (context, hasLoadingRankRebateList) {
                  return hasLoadingRankRebateList
                      ? UiLoadingWidget(isFont: true)
                      : BlocSelector<LeaderboardBloc, LeaderboardState, List<PublicRankRebateItem>>(
                          selector: (state) => state.rankRebateList,
                          builder: (context, rows) {
                            return UiDataTable.dataTable2(
                              context,
                              [
                                context.text.stats_rank,
                                context.text.stats_user,
                                context.text.stats_invitees_count,
                                context.text.stats_rebate,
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
                              rowBuilder: (BuildContext context, _, int row) =>
                              row == 0 ? TopRankWidget(items: rows.take(3).toList()) : null,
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
