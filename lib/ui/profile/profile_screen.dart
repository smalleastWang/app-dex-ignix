import 'package:ignix/core/di/injection_locator.dart';
import 'package:ignix/ui/common/shared/ui_size.dart';
import 'package:ignix/ui/common/shared/ui_size_box.dart';
import 'package:ignix/ui/common/shared/ui_tab_bar.dart';
import 'package:ignix/ui/common/widgets/title_widget.dart';
import 'package:ignix/ui/profile/bloc/profile_event.dart';
import 'package:ignix/ui/profile/widget/positions_widget.dart';
import 'package:ignix/ui/settings_network_line/bloc/network_line_bloc.dart';
import 'package:ignix/ui/settings_network_line/bloc/network_line_state.dart';
import 'package:flutter/material.dart';
import 'package:ignix/core/extensions/context_ext.dart';
import 'package:extended_tabs/extended_tabs.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'bloc/profile_bloc.dart';
import 'widget/assets_widget.dart';
import 'widget/center_widget.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<StatefulWidget> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> with TickerProviderStateMixin {
  late final TabController _tabController = TabController(length: 2, vsync: this);

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<ProfileBloc>()..add(ProfileEvent.initialize()),
      child: BlocListener<NetworkLineBloc, NetworkLineState>(
        listener: (context, state) {},
        listenWhen: (previous, current) {
          return previous.index != current.index;
        },
        child: Scaffold(
          body: SafeArea(
            child: UiSize.screenPaddingHorizontalAndTop(
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  TitleWidget(title: context.text.profile_overview),
                  UiSizeBox.gapVertical(16.w),
                  CenterWidget(),
                  UiSizeBox.gapVertical(16.w),
                  UiTabBar.style2(
                    context,
                    tabs: [
                      context.text.profile_balance,
                      context.text.profile_positions,
                    ],
                    controller: _tabController,
                  ),
                  UiSizeBox.gapVertical(16.w),
                  Expanded(
                    child: ExtendedTabBarView(
                      shouldIgnorePointerWhenScrolling: false,
                      controller: _tabController,
                      children: [
                        AssetsWidget(),
                        PositionsWidget(),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
