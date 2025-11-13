import 'package:iginx/core/extensions/context_ext.dart';
import 'package:iginx/ui/common/shared/ui_size_box.dart';
import 'package:iginx/ui/common/shared/ui_tab_bar.dart';
import 'package:extended_tabs/extended_tabs.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'invitee_list_widget.dart';
import 'rebates_history_widget.dart';

class FooterWidget extends StatefulWidget {
  const FooterWidget({super.key});

  @override
  State<StatefulWidget> createState() {
    return _FooterState();
  }
}

class _FooterState extends State<FooterWidget> with TickerProviderStateMixin {
  late final TabController _tabController = TabController(length: 2, vsync: this);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        UiSizeBox.gapVertical(16.w),
        UiTabBar.style2(
          context,
          tabs: [
            context.text.referrals_invitee_list,
            context.text.referrals_rebates_history,
          ],
          controller: _tabController,
        ),
        UiSizeBox.gapVertical(12.w),
        Expanded(
          child: ExtendedTabBarView(
            shouldIgnorePointerWhenScrolling: false,
            physics: LessSpringClampingScrollPhysics(),
            controller: _tabController,
            children: [
              InviteeListWidget(),
              RebatesHistoryWidget(),
            ],
          ),
        ),
      ],
    );
  }
}
