import 'package:iginx/core/extensions/context_ext.dart';
import 'package:iginx/domain/user/entities/rebate_list_item.dart';
import 'package:iginx/generated/assets.gen.dart';
import 'package:iginx/ui/common/shared/ui_size_box.dart';
import 'package:iginx/ui/common/shared/ui_text.dart';
import 'package:iginx/ui/common/utils/string_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class UiCardForRebatesWidget extends StatefulWidget {
  final RebateListItem item;
  final VoidCallback? onCopy;

  const UiCardForRebatesWidget({
    super.key,
    required this.item,
    this.onCopy,
  });

  @override
  State<StatefulWidget> createState() {
    return _UiCardForRebates();
  }
}

class _UiCardForRebates extends State<UiCardForRebatesWidget> {
  bool hasCopy = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: context.themeColors.background,
        borderRadius: BorderRadius.circular(16.w),
        border: Border.all(
          color: context.colorScheme.secondary,
          width: 1.w,
        ),
      ),
      margin: EdgeInsets.only(bottom: 16.w),
      padding: EdgeInsets.only(left: 14.w, right: 14.w, top: 12.w, bottom: 12.w),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: _bulidForItem(
                  context,
                  context.text.referrals_user_id,
                  widget.item.accountId,
                  onCopy: () => Clipboard.setData(ClipboardData(text: "${widget.item.accountId}")),
                ),
              ),
              Expanded(
                child: _bulidForItem(
                  context,
                  context.text.referrals_nickname,
                  widget.item.userName,
                ),
              ),
              Expanded(
                child: _bulidForItem(
                  context,
                  context.text.referrals_time,
                  widget.item.createdAt.formatIsoyyyyMMdd,
                  crossAxisAlignment: CrossAxisAlignment.end,
                ),
              ),
            ],
          ),
          UiSizeBox.gapVertical(12.w),
          Row(
            children: [
              Expanded(
                child: _bulidForItem(
                  context,
                  context.text.referrals_referral_rete,
                  widget.item.rebateRate.formattedOfPercent1,
                ),
              ),
              Expanded(
                child: _bulidForItem(
                  context,
                  context.text.referrals_total_flat_fee,
                  widget.item.tradeFeeFlat?.formatted2 ?? "0",
                ),
              ),
              Expanded(
                child: _bulidForItem(
                  context,
                  context.text.referrals_total_winnings,
                  widget.item.tradePnlShare,
                  crossAxisAlignment: CrossAxisAlignment.end,
                ),
              ),
            ],
          ),
          UiSizeBox.gapVertical(12.w),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _bulidForItem(
                context,
                context.text.referrals_rebates_rebates,
                "${widget.item.rebate} ${widget.item.coinName}",
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _bulidForItem(
    BuildContext context,
    String title,
    String? content, {
    VoidCallback? onCopy,
    CrossAxisAlignment? crossAxisAlignment,
  }) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: crossAxisAlignment ?? CrossAxisAlignment.start,
      children: [
        UiText.text(
          title,
          context.colorScheme.onSecondary,
          10.sp,
          fontWeight: FontWeight.w500,
        ),
        UiSizeBox.gapVertical(4.w),
        Row(
          mainAxisAlignment: crossAxisAlignment == null ? MainAxisAlignment.start : MainAxisAlignment.end,
          children: [
            ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: (context.screenWidth - 64.w) / 3.0 - (onCopy != null ? 26.w : 6.w),
              ),
              child: UiText.text(
                content ?? "",
                context.colorScheme.onPrimary,
                12.sp,
                fontWeight: FontWeight.w600,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            if (onCopy != null) ...[
              UiSizeBox.gapVertical(4.w),
              InkWell(
                onTap: () {
                  onCopy.call();
                  Future.delayed(const Duration(seconds: 5)).then((value) {
                    if (context.mounted) {
                      setState(() => hasCopy = true);
                    }
                  });
                  setState(() => hasCopy = true);
                },
                child: hasCopy
                    ? Assets.images_icons_ic_arrow_selected.svg(
                        width: 16.w,
                        height: 16.w,
                      )
                    : Assets.images_icons_ic_copy.svg(
                        width: 16.w,
                        height: 16.w,
                      ),
              ),
            ]
          ],
        ),
      ],
    );
  }
}
