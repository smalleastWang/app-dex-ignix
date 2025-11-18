import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/domain/public/usecase/get_rank_account_use_case.dart';
import 'package:ignix/domain/public/usecase/get_rank_position_use_case.dart';
import 'package:ignix/generated/assets.gen.dart';
import 'package:ignix/ui/common/shared/ui_size_box.dart';
import 'package:ignix/ui/common/shared/ui_tab_bar.dart';
import 'package:ignix/ui/common/shared/ui_text.dart';
import 'package:ignix/ui/leaderboard/bloc/leaderboard_bloc.dart';
import 'package:ignix/ui/leaderboard/bloc/leaderboard_event.dart';
import 'package:extended_tabs/extended_tabs.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'selected_sheet.dart';
import 'top_traders_widget.dart';
import 'top_trades_widget.dart';

enum SearchType {
  trades,
  traders;
}

class SearchWidget extends StatefulWidget {
  final SearchType type;

  const SearchWidget({required this.type, super.key});

  @override
  State<StatefulWidget> createState() => _Search();
}

class _Search extends State<SearchWidget> with TickerProviderStateMixin {
  late final TabController _tabController = TabController(length: 4, vsync: this);

  List<String> dateRangs = ["1D", "7D", "1M", "All"];

  List<bool> forces = [false, false, false, false];

  String get orderBy => selectedValue == context.text.stats_pnl
      ? "pnl"
      : selectedValue == context.text.stats_roi
          ? "roe"
          : selectedValue == context.text.stats_top_gainers
              ? "pnl"
              : selectedValue == context.text.stats_top_donors
                  ? "pnl_asc"
                  : "pnl";

  String get selectedValue => __selectedValue();

  String? _selectedValue;

  String __selectedValue() {
    List<String> items = widget.type == SearchType.trades
        ? [
            context.text.stats_pnl,
            context.text.stats_roi,
            // pnl, roe
          ]
        : [
            context.text.stats_top_gainers,
            context.text.stats_top_donors,
            // pnl, pnl_asc
          ];

    return _selectedValue ?? (widget.type == SearchType.trades ? items.first : items.first);
  }

  int index = 0;

  @override
  void initState() {
    _tabController.addListener(() {
      if (index == _tabController.index) return;
      index = _tabController.index;
      reloadAllData();
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      reloadAllData();
    });

    super.initState();
  }

  Future<void> reloadAllData() async {
    if (widget.type == SearchType.trades) {
      context.read<LeaderboardBloc>().add(
            LeaderboardEvent.getPublicRankPosition(
              params: RankPositionParams(dateRang: dateRangs[_tabController.index], orderBy: orderBy),
              force: forces[_tabController.index],
            ),
          );
      forces[_tabController.index] = true;
    } else if (widget.type == SearchType.traders) {
      context.read<LeaderboardBloc>().add(
            LeaderboardEvent.getPublicRankAccount(
              params: RankAccountParams(dateRang: dateRangs[_tabController.index], orderBy: orderBy),
              force: false,
            ),
          );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            UiTabBar.tabBar(
              context,
              tabs: [
                context.text.stats_1d,
                context.text.stats_7d,
                context.text.stats_1m,
                context.text.stats_all_time,
              ],
              controller: _tabController,
            ),
            if (widget.type == SearchType.trades) ...[
              Spacer(),
              InkWell(
                onTap: () => SelectedSheet.show(
                  context,
                  widget.type == SearchType.trades
                      ? [
                          context.text.stats_pnl,
                          context.text.stats_roi,
                          // pnl, roe
                        ]
                      : [
                          context.text.stats_top_gainers,
                          context.text.stats_top_donors,
                          // pnl, pnl_asc
                        ],
                  selected: selectedValue,
                  onTap: (value) {
                    setState(() {
                      _selectedValue = value;
                    });

                    forces = [true, true, true, true];
                    reloadAllData();
                  },
                ),
                child: SizedBox(
                  height: 30.w,
                  // decoration: BoxDecoration(
                  //   color: context.colorScheme.secondary,
                  //   borderRadius: BorderRadius.circular(8.w),
                  // ),
                  // padding: EdgeInsets.symmetric(horizontal: 15.w),
                  child: Row(
                    children: [
                      UiText.text(
                        selectedValue,
                        context.colorScheme.onPrimary,
                        12.sp,
                        fontWeight: FontWeight.w500,
                      ),
                      UiSizeBox.gapHorizontal(8.w),
                      Assets.images_icons_ic_arrow_down.svg(
                        width: 8.w,
                        height: 4.w,
                        colorFilter: ColorFilter.mode(context.colorScheme.onPrimary, BlendMode.srcIn),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ],
        ),
        UiSizeBox.gapVertical(16.w),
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
          child: ExtendedTabBarView(
            shouldIgnorePointerWhenScrolling: false,
            controller: _tabController,
            cacheExtent: 4,
            physics: NeverScrollableClampingScrollPhysics(),
            children: [
              if (widget.type == SearchType.trades)
                ...dateRangs.map((e) => TopTradesWidget(dateRang: e, orderBy: orderBy)),
              if (widget.type == SearchType.traders) ...[
                ...dateRangs.map((e) => TopTradersWidget(dateRang: e, orderBy: "pnl")),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
