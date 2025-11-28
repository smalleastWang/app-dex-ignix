import 'package:ignix/core/di/injection_locator.dart';
import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/ui/common/shared/ui_size.dart';
import 'package:ignix/ui/common/shared/ui_size_box.dart';
import 'package:ignix/ui/common/shared/ui_tab_bar.dart';
import 'package:ignix/ui/common/widgets/title_widget.dart';
import 'package:ignix/ui/leaderboard/bloc/leaderboard_bloc.dart';
import 'package:ignix/ui/leaderboard/bloc/leaderboard_state.dart';
import 'package:extended_tabs/extended_tabs.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'widget/search_widget.dart';
import 'widget/top_referrers_widget.dart';

class LeaderboardScreen extends StatefulWidget {
  const LeaderboardScreen({super.key});

  @override
  State<StatefulWidget> createState() {
    return _FooterState();
  }
}

class _FooterState extends State<LeaderboardScreen> with TickerProviderStateMixin {
  late final TabController _tabController = TabController(length: 3, vsync: this);

  final List<SyncScrollController> _scrollControllers = [];

  @override
  void initState() {
    for (int i = 0; i < 4; i++) {
      SyncScrollController scrollController = SyncScrollController(keepScrollOffset: false);
      _scrollControllers.add(scrollController);
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<LeaderboardBloc>(),
      child: BlocBuilder<LeaderboardBloc, LeaderboardState>(
        builder: (context, state) {
          return Scaffold(
            appBar: AppBar(
              title: TitleWidget(title: context.text.stats_leaderboard),
            ),
            body: SafeArea(
              child: UiSize.screenPaddingHorizontal(
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // UiSizeBox.gapVertical(16.w),
                    UiTabBar.style2(
                      context,
                      tabs: [
                        context.text.stats_top_trades,
                        context.text.stats_top_traders,
                        context.text.stats_top_referrers,
                      ],
                      controller: _tabController,
                    ),
                    UiSizeBox.gapVertical(16.w),
                    Expanded(
                      child: ExtendedTabBarView(
                        shouldIgnorePointerWhenScrolling: false,
                        controller: _tabController,
                        cacheExtent: 4,
                        physics: NeverScrollableClampingScrollPhysics(),
                        children: const [
                          SearchWidget(type: SearchType.trades),
                          SearchWidget(type: SearchType.traders),
                          TopReferrersWidget(),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
