import 'package:iginx/core/extensions/context_ext.dart';
import 'package:iginx/domain/public/entities/public_rank_contest_item.dart';
import 'package:iginx/generated/assets.gen.dart';
import 'package:iginx/generated/colors.gen.dart';
import 'package:iginx/ui/common/shared/ui_alert_dialog.dart';
import 'package:iginx/ui/common/shared/ui_data_table.dart';
import 'package:iginx/ui/common/shared/ui_data_table_detail.dart';
import 'package:iginx/ui/common/shared/ui_loading.dart';
import 'package:iginx/ui/common/shared/ui_size_box.dart';
import 'package:iginx/ui/common/shared/ui_text.dart';
import 'package:iginx/ui/leaderboard/bloc/leaderboard_bloc.dart';
import 'package:iginx/ui/leaderboard/bloc/leaderboard_event.dart';
import 'package:iginx/ui/leaderboard/bloc/leaderboard_state.dart';
import 'package:iginx/ui/settings_network_line/bloc/network_line_bloc.dart';
import 'package:iginx/ui/settings_network_line/bloc/network_line_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ContestWidget extends StatefulWidget {
  const ContestWidget({super.key});

  @override
  State<StatefulWidget> createState() {
    return _Contest();
  }
}

class _Contest extends State<ContestWidget> with TickerProviderStateMixin {
  void reloadAllData() {
    context.read<LeaderboardBloc>().add(LeaderboardEvent.getPublicRankContest());
  }

  @override
  void initState() {
    reloadAllData();
    super.initState();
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
      child: Column(
        children: [
          SizedBox(
            height: 62.w,
            child: InkWell(
              onTap: () {
                UiAlertDialog.show(
                  context: context,
                  title: context.text.stats_competition_rules,
                  wContent: SizedBox(
                    width: 275.w,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        UiSizeBox.gapVertical(24.w),
                        _item("1.", context.text.stats_competition_rules_1),
                        UiSizeBox.gapVertical(12.w),
                        _item("2.", context.text.stats_competition_rules_2),
                        _item(" •", context.text.stats_competition_rules_22),
                        _item(" •", context.text.stats_competition_rules_23),
                        _item(" •", context.text.stats_competition_rules_24),
                        _item(" •", context.text.stats_competition_rules_25),
                        _item(" •", context.text.stats_competition_rules_26),
                        UiSizeBox.gapVertical(24.w),
                      ],
                    ),
                  ),
                  butDone: context.text.settings_about_us_check_update_ok,
                );
              },
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Assets.images_icons_ic_stats_contest.svg(width: 14.w, height: 14.w),
                  UiSizeBox.gapHorizontal(4.w),
                  UiText.text(
                    context.text.stats_competition_rules,
                    ColorName.white,
                    12.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: RefreshIndicator(
              onRefresh: () async {
                reloadAllData();
              },
              child: BlocSelector<LeaderboardBloc, LeaderboardState, bool>(
                selector: (state) => state.hasLoadingRankContestList,
                builder: (context, hasLoadingRankContestList) {
                  return hasLoadingRankContestList
                      ? UiLoadingWidget(isFont: true)
                      : BlocSelector<LeaderboardBloc, LeaderboardState, List<PublicRankContestItem>>(
                          selector: (state) => state.rankContestList,
                          builder: (context, rows) {
                            return UiDataTable.dataTable2(
                              context,
                              [
                                "${context.text.stats_rank} / ${context.text.stats_user}",
                                context.text.trade_symbol,
                                "${context.text.stats_pnl}\$ / ${context.text.stats_roi}%",
                              ],
                              rows,
                              onRowTap: (index, item) => UiDataTableDetail.show(
                                context,
                                "${context.text.stats_contest} ${context.text.details}",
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
                              ),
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

  Widget _item(String title, String content) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: 16.w,
          child: UiText.text(
            title,
            ColorName.white,
            12.sp,
            fontWeight: FontWeight.w400,
            height: 1.2,
            maxLines: 1,
          ),
        ),
        Expanded(
          child: UiText.text(
            content,
            ColorName.white,
            12.sp,
            fontWeight: FontWeight.w400,
            height: 1.2,
            maxLines: 3,
            textAlign: TextAlign.start,
          ),
        ),
      ],
    );
  }
}
