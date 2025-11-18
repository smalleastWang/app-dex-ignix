import 'package:ignix/core/di/injection_locator.dart';
import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/domain/user/entities/assets_record_type.dart';
import 'package:ignix/generated/assets.gen.dart';
import 'package:ignix/ui/common/shared/ui_size.dart';
import 'package:ignix/ui/common/shared/ui_size_box.dart';
import 'package:ignix/ui/common/shared/ui_tab_bar.dart';
import 'package:ignix/ui/common/shared/ui_text.dart';
import 'package:ignix/ui/leaderboard/widget/selected_sheet.dart';
import 'package:ignix/ui/profile_history/bloc/profile_history_bloc.dart';
import 'package:ignix/ui/profile_history/widget/deposits_widget.dart';
import 'package:ignix/ui/profile_history/widget/withdraws_widget.dart';
import 'package:extended_tabs/extended_tabs.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import 'bloc/profile_history_event.dart';
import 'bloc/profile_history_state.dart';
import 'widget/internal_transfer_widget.dart';

class ProfileHistoryScreen extends StatefulWidget {
  const ProfileHistoryScreen({super.key});

  @override
  State<ProfileHistoryScreen> createState() => _ProfileHistoryScreenState();
}

class _ProfileHistoryScreenState extends State<ProfileHistoryScreen> with TickerProviderStateMixin {
  late final TabController _tabController;

  AssetsRecordType selectedValue = AssetsRecordType.internalDeposit;

  int index = 0;

  BuildContext? _context;

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _tabController.addListener(() {
      if (index == _tabController.index) return;
      setState(() {
        index = _tabController.index;
      });
    });
  }

  Future<void> reloadAllData() async {
    _context?.read<ProfileHistoryBloc>().add(GetAssetRecordByActions(type: selectedValue));
  }

  @override
  Widget build(BuildContext context) {
    final List<String> tabs = [
      context.text.deposit,
      context.text.withdraw,
      context.text.profile_history_internal_transfer,
    ];

    return BlocProvider(
      create: (_) => getIt<ProfileHistoryBloc>(),
      child: BlocBuilder<ProfileHistoryBloc, ProfileHistoryState>(
        builder: (context, state) {
          _context = context;
          return Scaffold(
            appBar: AppBar(
              leading: IconButton(
                icon: Assets.images_icons_ic_back
                    .svg(colorFilter: ColorFilter.mode(context.colorScheme.onPrimary, BlendMode.srcIn)),
                onPressed: () => context.pop(),
              ),
              title: Text(context.text.profile_history),
              centerTitle: true,
            ),
            body: SafeArea(
              child: UiSize.screenPaddingHorizontal(
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    UiSizeBox.gapVertical(16.w),
                    Row(
                      children: [
                        UiTabBar.tabBar(
                          context,
                          tabs: tabs,
                          controller: _tabController,
                        ),
                        if (index == 2) ...[
                          Spacer(),
                          InkWell(
                            onTap: () => SelectedSheet.show(
                              context,
                              [
                                context.text.profile_history_receive,
                                context.text.profile_history_send,
                                // pnl, roe
                              ],
                              selected: selectedValue == AssetsRecordType.internalDeposit
                                  ? context.text.profile_history_receive
                                  : context.text.profile_history_send,
                              onTap: (value) {
                                setState(() {
                                  selectedValue = value == context.text.profile_history_receive
                                      ? AssetsRecordType.internalDeposit
                                      : AssetsRecordType.internalWithdraw;
                                });
                                reloadAllData();
                              },
                            ),
                            child: SizedBox(
                              child: Row(
                                children: [
                                  UiText.text(
                                    selectedValue == AssetsRecordType.internalDeposit
                                        ? context.text.profile_history_receive
                                        : context.text.profile_history_send,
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
                    Expanded(
                      child: ExtendedTabBarView(
                        controller: _tabController,
                        children: [
                          const DepositsWidget(),
                          const WithdrawsWidget(),
                          InternalTransferWidget(assetsRecordType: selectedValue),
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
