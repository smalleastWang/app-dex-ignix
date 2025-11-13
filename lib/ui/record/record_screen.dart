import 'package:iginx/core/extensions/context_ext.dart';
import 'package:iginx/generated/assets.gen.dart';
import 'package:iginx/ui/common/shared/ui_text.dart';
import 'package:iginx/ui/record_position_history/record_position_history_screen.dart';
import 'package:iginx/ui/record_transaction_history/record_transaction_history_screen.dart';
import 'package:iginx/ui/recorde_trade_history/recorde_trade_history_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class RecordScreen extends StatefulWidget {
  const RecordScreen({super.key});

  @override
  State<StatefulWidget> createState() => _RecordScreenState();
}

class _RecordScreenState extends State<RecordScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
            icon: Assets.images_icons_ic_back
                .svg(colorFilter: ColorFilter.mode(context.colorScheme.onPrimary, BlendMode.srcIn)),
            onPressed: () => context.pop()),
        title: Text(context.text.record_record),
        centerTitle: true,
        bottom: TabBar(
          isScrollable: true,
          dividerColor: context.themeColors.divider,
          dividerHeight: 0.5.w,
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          indicatorPadding: EdgeInsets.zero,
          labelPadding: EdgeInsets.only(right: 8.w),
          unselectedLabelStyle:
              UiText.textStyle(context.themeColors.tabUnselectedText, 12.sp, fontWeight: FontWeight.w500),
          labelStyle: UiText.textStyle(context.themeColors.tabSelectedText, 12.sp, fontWeight: FontWeight.w500),
          indicator: UnderlineTabIndicator(borderSide: BorderSide(color: context.themeColors.tabIndicator, width: 2.w)),
          tabAlignment: TabAlignment.start,
          indicatorSize: TabBarIndicatorSize.label,
          controller: _tabController,
          tabs: [
            Tab(text: context.text.record_trade_history),
            Tab(text: context.text.record_transaction_history),
            Tab(text: context.text.record_position_history),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: const [
          RecordeTradeHistoryScreen(),
          RecordTransactionHistoryScreen(),
          RecordPositionHistoryScreen(),
        ],
      ),
    );
  }
}
