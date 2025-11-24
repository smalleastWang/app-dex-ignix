import 'package:ignix/core/di/injection_locator.dart';
import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/ui/common/shared/ui_size.dart';
import 'package:ignix/ui/common/shared/ui_size_box.dart';
import 'package:ignix/ui/common/shared/ui_tab_bar.dart';
import 'package:ignix/ui/common/shared/ui_text.dart';
import 'package:ignix/ui/common/utils/string_utils.dart';
import 'package:ignix/ui/common/widgets/title_widget.dart';
import 'package:ignix/ui/settings/bloc/account_bloc.dart';
import 'package:ignix/ui/settings/bloc/account_state.dart';
import 'package:ignix/ui/stats/bloc/stats_bloc.dart';
import 'package:ignix/ui/stats/bloc/stats_event.dart';
import 'package:ignix/ui/stats/bloc/stats_state.dart';
import 'package:extended_tabs/extended_tabs.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'widget/pair_profit_account_widget.dart';
import 'widget/pair_profit_public_widget.dart';

class StatsScreen extends StatefulWidget {
  final bool isOpenMyPairsData;

  const StatsScreen({
    super.key,
    required this.isOpenMyPairsData,
  });

  @override
  State<StatefulWidget> createState() => _StatsScreenState();
}

class _StatsScreenState extends State<StatsScreen> with TickerProviderStateMixin {
  late TabController _tabController;

  bool isOpen = true;

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    if (widget.isOpenMyPairsData) {
      _tabController.index = 1;
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocSelector<AccountBloc, AccountState, bool>(
      selector: (state) => state.futureFlag,
      builder: (context, futureFlag) {
        List<String> tabs = futureFlag
            ? [context.text.stats_platform_pairs_data]
            : [context.text.stats_platform_pairs_data, context.text.stats_my_pairs_data];

        if (isOpen) {
          isOpen = false;
          _tabController.dispose();
          _tabController = TabController(length: tabs.length, vsync: this);
          if (!futureFlag && widget.isOpenMyPairsData) {
            _tabController.index = 1;
          }
        }

        return BlocProvider(
          create: (_) => getIt<StatsBloc>()
            ..add(StatsEvent.getPublicPairProfitStats())
            // ..add(StatsEvent.getAccountPairProfitStats())
            ..add(StatsEvent.getPlatformStatus()),
          child: BlocBuilder<StatsBloc, StatsState>(
            builder: (context, state) {
              return Scaffold(
                body: SafeArea(
                  child: UiSize.screenPaddingHorizontalAndTop(
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        TitleWidget(title: context.text.stats),
                        if (!futureFlag) ...[
                          UiSizeBox.gapVertical(16.w),
                          BlocBuilder<StatsBloc, StatsState>(
                            builder: (context, state) {
                              return Wrap(
                                spacing: 12.w,
                                runSpacing: 12.w,
                                children: [
                                  _buildItemChip(
                                    context.text.stats_total_trading_volume,
                                    (state.platformStatus.totalTradingVolume?.toString())?.formattedOfUnitAt$ ?? "",
                                  ),
                                  _buildItemChip(
                                    context.text.stats_total_traders,
                                    (state.platformStatus.totalUsers?.toString())?.formattedOfUnit ?? "",
                                  ),
                                  _buildItemChip(
                                    context.text.stats_platform_total_fee_savings,
                                    (state.platformStatus.savedFees?.toString())?.formattedOfUnitAt$ ?? "",
                                  ),
                                  _buildItemChip(
                                    context.text.stats_my_total_fee_savings,
                                    (state.platformStatus.userSavedFees?.toString())?.formattedOfUnitAt$ ?? "",
                                  ),
                                ],
                              );
                            },
                          ),
                        ],
                        UiSizeBox.gapVertical(16.w),
                        UiTabBar.style2(
                          context,
                          tabs: tabs,
                          controller: _tabController,
                        ),
                        Expanded(
                          child: ExtendedTabBarView(
                            shouldIgnorePointerWhenScrolling: true,
                            controller: _tabController,
                            physics: NeverScrollableClampingScrollPhysics(),
                            children: [
                              const PairProfitPublicWidget(),
                              if (!futureFlag) PairProfitAccountWidget(),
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
      },
    );
  }

  Widget _buildItemChip(String title, String content) {
    return Chip(
      label: Container(
        width: 170.w,
        height: 59.w,
        padding: EdgeInsets.symmetric(vertical: 12.w, horizontal: 16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            UiText.text(
              content,
              context.colorScheme.onPrimary,
              14.sp,
              fontWeight: FontWeight.w600,
            ),
            UiText.text(
              title,
              context.colorScheme.onSecondary,
              10.sp,
              fontWeight: FontWeight.w500,
            ),
          ],
        ),
      ),
      visualDensity: VisualDensity.compact,
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      elevation: 0,
      labelPadding: EdgeInsets.zero,
      padding: EdgeInsets.zero,
      backgroundColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8.w),
      ),
      side: BorderSide(color: context.colorScheme.secondary, width: 1.w),
    );
  }
}
