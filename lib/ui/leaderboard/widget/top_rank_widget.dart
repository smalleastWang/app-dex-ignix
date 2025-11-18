import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/core/utils/order_way_utils.dart';
import 'package:ignix/domain/public/entities/public_rank_account_item.dart';
import 'package:ignix/domain/public/entities/public_rank_position_item.dart';
import 'package:ignix/domain/public/entities/public_rank_rebate_item.dart';
import 'package:ignix/generated/assets.gen.dart';
import 'package:ignix/ui/common/shared/ui_layer_date_cell.dart';
import 'package:ignix/ui/common/shared/ui_size_box.dart';
import 'package:ignix/ui/common/shared/ui_text.dart';
import 'package:ignix/ui/common/utils/string_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

typedef ValueChanged<T> = void Function(int, T value);

class TopRankWidget<T> extends StatelessWidget {
  final List<T> items;
  final ValueChanged<T>? onTapItem;

  const TopRankWidget({
    super.key,
    required this.items,
    this.onTapItem,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      // spacing: 4.w,
      // runSpacing: 0,
      children: [
        if (items.length == 1)
          InkWell(
            onTap: () => onTapItem?.call(1, items.first),
            child: _buildItemChip(context, 1, items.first),
          ),
        if (items.length == 2) ...[
          InkWell(
            onTap: () => onTapItem?.call(2, items.first),
            child: _buildItemChip(context, 2, items.last),
          ),
          InkWell(
            onTap: () => onTapItem?.call(1, items.first),
            child: _buildItemChip(context, 1, items.first),
          ),
        ],
        if (items.length == 3) ...[
          InkWell(
            onTap: () => onTapItem?.call(2, items[1]),
            child: _buildItemChip(context, 2, items[1]),
          ),
          InkWell(
            onTap: () => onTapItem?.call(1, items[0]),
            child: _buildItemChip(context, 1, items[0]),
          ),
          InkWell(
            onTap: () => onTapItem?.call(3, items[2]),
            child: _buildItemChip(context, 3, items[2]),
          ),
        ],
      ],
    );
  }

  Widget _buildItemChip(BuildContext context, int index, T item) {
    return Chip(
      label: Stack(
        children: [
          Container(
            width: 108.w,
            // height: 127.w,
            margin: EdgeInsets.only(top: 10.w, left: 10.w, bottom: 12.w),
            padding: EdgeInsets.symmetric(horizontal: 15.w),
            decoration: BoxDecoration(
              color: index == 1
                  ? context.themeColors.rank_1.withValues(alpha: 0.1)
                  : index == 2
                      ? context.themeColors.rank_2.withValues(alpha: 0.1)
                      : index == 3
                          ? context.themeColors.rank_3.withValues(alpha: 0.1)
                          : context.themeColors.rank_3.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(15.w),
            ),
            child: item is PublicRankRebateItem
                ? _buildWithPublicRankRebateItem(context, index, item)
                : item is PublicRankPositionItem
                    ? _buildWithPublicRankPositionItem(context, index, item)
                    : item is PublicRankAccountItem
                        ? _buildWithPublicRankAccountItem(context, index, item)
                        : SizedBox.shrink(),
          ),
          if (index == 1)
            Positioned(
              child: Assets.images_icons_ic_top_rank.svg(
                width: 38.w,
                height: 30.w,
              ),
            )
        ],
      ),
      visualDensity: VisualDensity.compact,
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      elevation: 0,
      labelPadding: EdgeInsets.zero,
      padding: EdgeInsets.zero,
      // backgroundColor: Colors.red,
      //ColorName.ff1e2020,
      // shape: RoundedRectangleBorder(
      //   borderRadius: BorderRadius.circular(16.w),
      // ),
      side: BorderSide.none,
    );
  }

  Widget _buildWithPublicRankRebateItem(BuildContext context, int index, PublicRankRebateItem item) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        UiSizeBox.gapVertical(12.w),
        UiText.text(
          "TOP $index",
          index == 1
              ? context.themeColors.rank_1
              : index == 2
                  ? context.themeColors.rank_2
                  : index == 3
                      ? context.themeColors.rank_3
                      : context.themeColors.rank_3,
          14.sp,
          fontWeight: FontWeight.w700,
        ),
        UiSizeBox.gapVertical(6.w),
        UiText.text(
          item.userName ?? "",
          context.colorScheme.onPrimary,
          12.sp,
          fontWeight: FontWeight.w600,
        ),
        UiSizeBox.gapVertical(6.w),
        UiText.text(
          context.text.stats_rebate,
          context.colorScheme.onSecondary,
          10.sp,
          fontWeight: FontWeight.w500,
        ),
        UiSizeBox.gapVertical(6.w),
        UiText.text(
          item.referralRebate.formatted$2And,
          context.colorScheme.primary,
          12.sp,
          fontWeight: FontWeight.w600,
        ),
        UiSizeBox.gapVertical(6.w),
        UiText.text(
          context.text.stats_invitees_count,
          context.colorScheme.onSecondary,
          10.sp,
          fontWeight: FontWeight.w500,
        ),
        UiSizeBox.gapVertical(6.w),
        UiText.text(
          "${item.referralNum}",
          context.colorScheme.onPrimary,
          12.sp,
          fontWeight: FontWeight.w600,
        ),
        UiSizeBox.gapVertical(12.w),
      ],
    );
  }

  Widget _buildWithPublicRankPositionItem(BuildContext context, int index, PublicRankPositionItem item) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        UiSizeBox.gapVertical(12.w),
        UiText.text(
          "TOP $index",
          index == 1
              ? context.themeColors.rank_1
              : index == 2
                  ? context.themeColors.rank_2
                  : index == 3
                      ? context.themeColors.rank_3
                      : context.themeColors.rank_3,
          14.sp,
          fontWeight: FontWeight.w700,
        ),
        UiSizeBox.gapVertical(6.w),
        UiText.text(
          item.userName ?? "",
          context.colorScheme.onPrimary,
          12.sp,
          fontWeight: FontWeight.w600,
        ),
        UiSizeBox.gapVertical(6.w),
        UiLayerDateCell.layerPairLogoOfDataCell(
          context,
          logo: item.pairLogo,
          orderWay: OrderWayUtils.convert(item.side),
          mainAxisAlignment: MainAxisAlignment.center,
          height: 32.w,
        ),
        UiSizeBox.gapVertical(6.w),
        UiText.text(
          item.realizePnlUsd.formattedAdd$,
          context.colorScheme.primary,
          12.sp,
          fontWeight: FontWeight.w600,
        ),
        UiSizeBox.gapVertical(6.w),
        UiText.text(
          item.roe.formattedOfPercent,
          context.colorScheme.onSecondary,
          10.sp,
          fontWeight: FontWeight.w500,
        ),
        UiSizeBox.gapVertical(12.w),
      ],
    );
  }

  Widget _buildWithPublicRankAccountItem(BuildContext context, int index, PublicRankAccountItem item) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        UiSizeBox.gapVertical(12.w),
        UiText.text(
          "TOP $index",
          index == 1
              ? context.themeColors.rank_1
              : index == 2
                  ? context.themeColors.rank_2
                  : index == 3
                      ? context.themeColors.rank_3
                      : context.themeColors.rank_3,
          14.sp,
          fontWeight: FontWeight.w700,
        ),
        UiSizeBox.gapVertical(6.w),
        UiText.text(
          item.userName ?? "",
          context.colorScheme.onPrimary,
          12.sp,
          fontWeight: FontWeight.w400,
        ),
        UiSizeBox.gapVertical(6.w),
        UiText.text(
          item.totalPnl.formattedAdd$,
          context.colorScheme.onPrimary,
          12.sp,
          fontWeight: FontWeight.w400,
        ),
        UiSizeBox.gapVertical(12.w),
      ],
    );
  }
}
