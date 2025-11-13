import 'package:iginx/core/extensions/context_ext.dart';
import 'package:iginx/ui/common/shared/ui_size_box.dart';
import 'package:iginx/ui/common/shared/ui_tab_bar.dart';
import 'package:iginx/ui/discover/widget/pairs_widget.dart';
import 'package:iginx/ui/discover/widget/trade_widget.dart';
import 'package:extended_tabs/extended_tabs.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class FooterWidget extends StatefulWidget {
  const FooterWidget({super.key});

  @override
  State<StatefulWidget> createState() => _FooterState();
}

class _FooterState extends State<FooterWidget> with TickerProviderStateMixin {
  late final TabController _tabController = TabController(length: 2, vsync: this);

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        UiTabBar.style2(
          context,
          tabs: [
            context.text.discover_pairs,
            context.text.discover_public_trades,
          ],
          controller: _tabController,
        ),
        UiSizeBox.gapVertical(12.w),
        Expanded(
          child: ExtendedTabBarView(
            shouldIgnorePointerWhenScrolling: false,
            physics: BouncingScrollPhysics(),
            controller: _tabController,
            children: [
              const PairsWidget(),
              const TradeWidget(),
            ],
          ),
        ),
      ],
    );
  }
}
