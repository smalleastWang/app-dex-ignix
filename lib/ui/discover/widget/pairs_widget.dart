import 'package:iginx/core/extensions/context_ext.dart';
import 'package:iginx/generated/assets.gen.dart';
import 'package:iginx/ui/common/shared/ui_alert_dialog.dart';
import 'package:iginx/ui/common/shared/ui_size_box.dart';
import 'package:iginx/ui/common/shared/ui_tab_bar.dart';
import 'package:iginx/ui/common/shared/ui_text.dart';
import 'package:iginx/ui/discover/bloc/discover/discover_bloc.dart';
import 'package:iginx/ui/discover/bloc/discover/discover_event.dart';
import 'package:iginx/ui/discover/bloc/discover/discover_state.dart';
import 'package:iginx/ui/discover/widget/pair_favorite_widget.dart';
import 'package:iginx/ui/discover/widget/pair_innovation_widget.dart';
import 'package:iginx/ui/discover/widget/pair_list_widget.dart';
import 'package:iginx/ui/discover/widget/pair_meme_widget.dart';
import 'package:iginx/ui/discover/widget/pair_new_listing_widget.dart';
import 'package:iginx/ui/settings_network_line/bloc/network_line_bloc.dart';
import 'package:iginx/ui/settings_network_line/bloc/network_line_state.dart';
import 'package:extended_tabs/extended_tabs.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PairsWidget extends StatefulWidget {
  final bool? isSheet;

  const PairsWidget({super.key, this.isSheet = false});

  @override
  State<StatefulWidget> createState() {
    return _PairsState();
  }
}

class _PairsState extends State<PairsWidget> with TickerProviderStateMixin {
  late TabController _pairsTabController;

  @override
  void initState() {
    context.read<DiscoverBloc>().add(DiscoverEvent.reloadPairs());
    _pairsTabController = TabController(length: 5, vsync: this);
    _pairsTabController.addListener(_handleTabChange);
    super.initState();
  }

  @override
  void dispose() {
    _pairsTabController.dispose();
    super.dispose();
  }

  void _handleTabChange() {
    if (_pairsTabController.indexIsChanging) {
      final currentIndex = _pairsTabController.index;
      final previousIndex = _pairsTabController.previousIndex;

      if (!context.read<DiscoverBloc>().state.isDontShowAgain && currentIndex == 4) {
        UiAlertDialog.show(
          context: context,
          title: context.text.discover_pairs_innovation_zone_risk_alert,
          wContent: BlocProvider.value(
            value: context.read<DiscoverBloc>(),
            child: Container(
              padding: EdgeInsets.symmetric(vertical: 16.w),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  UiText.text2(
                    context.text.discover_pairs_innovation_zone_risk_alert_info,
                    color: context.colorScheme.onSecondary,
                    height: 1.3,
                    maxLines: 10,
                  ),
                  UiSizeBox.gapVertical(12.w),
                  BlocSelector<DiscoverBloc, DiscoverState, bool>(
                    selector: (state) => state.isDontShowAgain,
                    builder: (context, isDontShowAgain) {
                      return InkWell(
                        onTap: () {
                          context.read<DiscoverBloc>().add(DiscoverEvent.innovationConfirmAlert(!isDontShowAgain));
                        },
                        child: Row(
                          children: [
                            (isDontShowAgain
                                    ? Assets.images_icons_ic_checkbox_check
                                    : Assets.images_icons_ic_checkbox_uncheck)
                                .svg(
                              width: 20.w,
                              height: 20.w,
                              colorFilter: ColorFilter.mode(context.colorScheme.onSecondary, BlendMode.srcIn),
                            ),
                            SizedBox(width: 4.w),
                            UiText.text2(context.text.discover_pairs_innovation_dont_show_again),
                          ],
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
          butDone: context.text.discover_pairs_innovation_confirm_to_procceed,
          isClose: true,
          onClose: () => Future.delayed(Duration.zero, () {
            UiAlertDialog.disLoading();
            _pairsTabController.animateTo(previousIndex);
          }),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<NetworkLineBloc, NetworkLineState>(
      listener: (context, state) {
        context.read<DiscoverBloc>().add(DiscoverEvent.reloadPairs());
      },
      listenWhen: (previous, current) {
        return previous.index != current.index;
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          UiTabBar.tabBar(
            context,
            tabs: [
              context.text.discover_pairs_trending,
              context.text.discover_pairs_favorite,
              context.text.discover_pairs_new_listing,
              context.text.discover_pairs_meme,
              context.text.discover_pairs_innovation,
            ],
            controller: _pairsTabController,
            // labelStyle: widget.isSheet == true
            //     ? UiText.textStyle(context.colorScheme.onPrimary, 10.sp, fontWeight: FontWeight.w500)
            //     : null,
          ),
          UiSizeBox.gapVertical(12.w),
          Expanded(
            child: ExtendedTabBarView(
              shouldIgnorePointerWhenScrolling: false,
              physics: LessSpringClampingScrollPhysics(),
              controller: _pairsTabController,
              cacheExtent: 4,
              children: [
                PairListWidget(isSheet: widget.isSheet),
                PairFavoriteWidget(isSheet: widget.isSheet),
                PairNewListingWidget(isSheet: widget.isSheet),
                PairMemeWidget(isSheet: widget.isSheet),
                PairInnovationWidget(isSheet: widget.isSheet),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
