import 'dart:convert';

import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/core/extensions/image_ext.dart';
import 'package:ignix/domain/public/entities/notices_info.dart';
import 'package:ignix/generated/assets.gen.dart';
import 'package:ignix/ui/common/shared/ui_size_box.dart';
import 'package:ignix/ui/common/shared/ui_text.dart';
import 'package:ignix/ui/discover/bloc/discover/discover_bloc.dart';
import 'package:ignix/ui/discover/bloc/discover/discover_event.dart';
import 'package:ignix/ui/discover/bloc/discover/discover_state.dart';
import 'package:ignix/ui/trade/bloc/innovation/innovation_bloc.dart';
import 'package:ignix/ui/trade/bloc/innovation/innovation_event.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AdvWidget extends StatefulWidget {
  const AdvWidget({super.key});

  @override
  State<StatefulWidget> createState() {
    return _AdvState();
  }
}

class _AdvState extends State<AdvWidget> {
  @override
  Widget build(BuildContext context) {
    return BlocSelector<DiscoverBloc, DiscoverState, bool>(
      selector: (state) => state.hasHiddenAdv,
      builder: (context, hasHiddenAdv) {
        return Visibility(
          visible: !hasHiddenAdv,
          child: BlocSelector<DiscoverBloc, DiscoverState, bool>(
            selector: (state) => state.hasMergeAdv,
            builder: (context, hasMergeAdv) {
              return BlocSelector<DiscoverBloc, DiscoverState, NoticesItems?>(
                selector: (state) => state.notices.items,
                builder: (context, items) {
                  return hasMergeAdv
                      ? SizedBox(
                          height: 158.w,
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              Positioned(
                                top: 0,
                                child: SizedBox(
                                  width: context.screenWidth - 32.w,
                                  height: 134.w,
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      if (items?.billboard?.isNotEmpty == true) ...[
                                        Expanded(
                                          child: CarouselSlider(
                                            options: CarouselOptions(
                                              height: 134.w,
                                              viewportFraction: 1,
                                              enlargeCenterPage: false,
                                              enableInfiniteScroll: false,
                                              padEnds: false,
                                              autoPlay: false,
                                            ),
                                            items: items?.billboard?.asMap().entries.map((item) {
                                              return Builder(
                                                builder: (BuildContext context) {
                                                  return _buildContainer([
                                                    _bulidGeneral(item.value),
                                                    _buildPage(item.key + 1, items.billboard?.length),
                                                  ]);
                                                },
                                              );
                                            }).toList(),
                                          ),
                                        ),
                                        UiSizeBox.gapHorizontal(12.w),
                                      ],
                                      if (items?.listPair?.isNotEmpty == true)
                                        Expanded(
                                          child: CarouselSlider(
                                            options: CarouselOptions(
                                              height: 134.w,
                                              viewportFraction: 1,
                                              enlargeCenterPage: false,
                                              enableInfiniteScroll: false,
                                              padEnds: false,
                                              autoPlay: false,
                                            ),
                                            items: items?.listPair?.asMap().entries.map((item) {
                                              return Builder(
                                                builder: (BuildContext context) {
                                                  return _buildContainer([
                                                    _bulidListPair(item.value),
                                                    _buildPage(item.key + 1, items.listPair?.length),
                                                  ]);
                                                },
                                              );
                                            }).toList(),
                                          ),
                                        ),
                                    ],
                                  ),
                                ),
                              ),
                              Positioned(
                                bottom: 0,
                                child: InkWell(
                                  child: SizedBox(
                                    height: 26.w,
                                    width: 120.w,
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Assets.images_icons_ic_adv_merge.svg(width: 16.w, height: 16.w),
                                      ],
                                    ),
                                  ),
                                  onTap: () => BlocProvider.of<DiscoverBloc>(context).add(DiscoverEvent.mergeAdv()),
                                ),
                              ),
                            ],
                          ),
                        )
                      : Container(
                          height: 36.w,
                          padding: EdgeInsets.symmetric(horizontal: 16.w),
                          margin: EdgeInsets.only(bottom: 16.w),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.all(Radius.circular(8.w)),
                            border: Border.fromBorderSide(
                              BorderSide(
                                color: context.colorScheme.secondary,
                                width: 1.w,
                              ),
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              SizedBox(
                                width: context.screenWidth - 90.w,
                                height: 36.w,
                                child: CarouselSlider(
                                  options: CarouselOptions(
                                    height: 36.w,
                                    viewportFraction: 1,
                                    enlargeCenterPage: false,
                                    enableInfiniteScroll: false,
                                    padEnds: false,
                                    autoPlay: true,
                                  ),
                                  items: [
                                    ...?items?.billboard?.map((i) => i.title),
                                    ...?items?.listPair
                                        ?.map((i) => "${context.text.discover_pairs_new_listing} - ${i.title}")
                                  ].asMap().entries.map((item) {
                                    return Builder(
                                      builder: (BuildContext context) {
                                        return ConstrainedBox(
                                          constraints: BoxConstraints(
                                            maxWidth: context.screenWidth - 90.w,
                                          ),
                                          child: Align(
                                            alignment: Alignment.centerLeft,
                                            child: UiText.text(
                                              item.value ?? "",
                                              context.colorScheme.onPrimary,
                                              14.sp,
                                              fontWeight: FontWeight.w600,
                                              textAlign: TextAlign.start,
                                            ),
                                          ),
                                        );
                                      },
                                    );
                                  }).toList(),
                                ),
                              ),
                              InkWell(
                                child: Assets.images_icons_ic_adv_open.svg(width: 16.w, height: 16.w),
                                onTap: () => BlocProvider.of<DiscoverBloc>(context).add(DiscoverEvent.mergeAdv()),
                              ),
                            ],
                          ),
                        );
                },
              );
            },
          ),
        );
      },
    );
  }

  Widget _bulidListPair(ListPair item) {
    ListPairInfo content = ListPairInfo.fromJson(jsonDecode(item.content ?? ""));
    return InkWell(
      onTap: () =>
          context.read<InnovationBloc>().add(InnovationEvent.initialize(pairId: content.pairId, context: context)),
      child: SizedBox(
        width: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            UiText.text(
              context.text.discover_pairs_new_listing,
              context.colorScheme.onPrimary,
              14.sp,
              fontWeight: FontWeight.w600,
            ),
            UiSizeBox.gapVertical(12.w),
            Row(
              children: [
                content.pairLogo!.toImage(
                  width: 24.w,
                  height: 24.w,
                  borderRadius: 12.w,
                ),
                UiSizeBox.gapHorizontal(4.w),
                UiText.text(
                  content.pairName ?? "",
                  context.colorScheme.onSecondary,
                  14.sp,
                  fontWeight: FontWeight.w600,
                  textAlign: TextAlign.start,
                  maxLines: 2,
                  height: 1.3,
                ),
              ],
            ),
            Spacer(),
            UiText.text(
              context.text.discover_trade_now,
              context.colorScheme.primary,
              12.sp,
              fontWeight: FontWeight.w500,
            ),
          ],
        ),
      ),
    );
  }

  Widget _bulidGeneral(Billboard item) {
    BillboardInfo content = BillboardInfo.fromJson(jsonDecode(item.content ?? ""));

    return InkWell(
      // onTap: () => CampaignScreenRoute().push(context),
      child: SizedBox(
        width: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            UiText.text(
              item.title ?? "",
              context.colorScheme.onPrimary,
              14.sp,
              fontWeight: FontWeight.w600,
            ),
            UiSizeBox.gapVertical(12.w),
            UiText.text(
              content.text ?? "",
              context.colorScheme.onSecondary,
              12.sp,
              fontWeight: FontWeight.w500,
              textAlign: TextAlign.start,
              maxLines: 3,
              height: 1.3,
            ),
            if (content.icon != null) ...[
              Spacer(),
              content.icon.toImage(
                width: 24.w,
                height: 24.w,
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildContainer(List<Widget> children) {
    return Container(
      height: 134.w,
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(8.w)),
        border: Border.fromBorderSide(
          BorderSide(color: context.themeColors.line, width: 1.w),
        ),
      ),
      child: Stack(
        children: children,
      ),
    );
  }

  Widget _buildPage(int index, int? total) {
    return Positioned(
      right: 0,
      bottom: 0,
      child: Row(
        children: [
          UiText.text(
            "$index",
            context.colorScheme.onPrimary,
            12.sp,
            fontWeight: FontWeight.w500,
          ),
          UiText.text(
            " / $total",
            context.colorScheme.onSecondary,
            10.sp,
            fontWeight: FontWeight.w500,
          ),
        ],
      ),
    );
  }

// Widget _bulidRewardsCampagin() {
//   return InkWell(
//     // onTap: () => CampaignScreenRoute().push(context),
//     child: SizedBox(
//       // width: double.infinity,
//       width: 173.w,
//       // decoration: BoxDecoration(
//       //   image: DecorationImage(
//       //     image: AssetImage(Assets.images_icons_bg_adv_png.path),
//       //   ),
//       // ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         mainAxisAlignment: MainAxisAlignment.start,
//         children: [
//           UiText.text(
//             context.text.adv_surf_rewards_campagin,
//             context.colorScheme.onPrimary,
//             20.sp,
//             fontWeight: FontWeight.w500,
//           ),
//           UiSizeBox.gapVertical(12.w),
//           UiText.text(
//             context.text.adv_surf_rewards_campagin_info("128"),
//             context.colorScheme.onSecondary,
//             14.sp,
//             fontWeight: FontWeight.w400,
//             textAlign: TextAlign.start,
//             maxLines: 2,
//             height: 1.3,
//           ),
//         ],
//       ),
//     ),
//   );
// }
//
// Widget _bulidTradingCompetition() {
//   return InkWell(
//     onTap: () async {
//       // StatsScreenRoute(isTradingCompetition: false).go(context);
//       // await Future.delayed(Duration(milliseconds: 1));
//       // if (!context.mounted) return;
//       // StatsScreenRoute(isTradingCompetition: true).go(context);
//     },
//     child: Container(
//       width: double.infinity,
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           UiText.text(
//             context.text.adv_surf_trading_competition,
//             context.colorScheme.onPrimary,
//             14.sp,
//             fontWeight: FontWeight.w600,
//           ),
//           SizedBox(
//             width: 240.w,
//             child: UiText.text(
//               context.text.adv_surf_trading_competition_info,
//               context.colorScheme.onSecondary,
//               12.sp,
//               fontWeight: FontWeight.w500,
//               textAlign: TextAlign.start,
//               maxLines: 3,
//               height: 1.3,
//             ),
//           ),
//         ],
//       ),
//     ),
//   );
// }
}
