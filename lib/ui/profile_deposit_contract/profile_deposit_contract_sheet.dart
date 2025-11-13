import 'package:iginx/core/extensions/context_ext.dart';
import 'package:iginx/generated/assets.gen.dart';
import 'package:iginx/ui/common/shared/ui_button.dart';
import 'package:iginx/ui/common/shared/ui_show_modal_bottom_sheet.dart';
import 'package:iginx/ui/common/shared/ui_size.dart';
import 'package:iginx/ui/common/shared/ui_size_box.dart';
import 'package:iginx/ui/common/shared/ui_text.dart';
import 'package:iginx/ui/common/widgets/tip_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

enum EventStatus {
  copy,
  iUnderstand;
}

typedef EventStatusCallback = void Function(EventStatus);

class ProfileDepositContractSheet {
  final EventStatusCallback? onTap;

  ProfileDepositContractSheet({
    this.onTap,
  });

  static void show(BuildContext context, String address, {EventStatusCallback? onTap}) {
    return ProfileDepositContractSheet()._show(context, address, onTap: onTap);
  }

  void _show(BuildContext context, String address, {EventStatusCallback? onTap}) {
    bool isCopy = false;

    return UiShowModalBottomSheet.show(
      context,
      height: 390.w,
      title: context.text.profile_transfer_contract_information,
      subTitle: context.text.profile_transfer_contract_address,
      isSubCenter: false,
      centerWidget: StatefulBuilder(
        builder: (BuildContext context, StateSetter setState) {
          return Column(
            children: [
              Card(
                elevation: 0,
                color: context.colorScheme.secondary,
                shape: RoundedRectangleBorder(
                  side: BorderSide(
                    color: context.colorScheme.secondary,
                    width: 1.w,
                  ),
                  borderRadius: BorderRadius.circular(8.w),
                ),
                child: ListTile(
                  minTileHeight: 36.w,
                  minVerticalPadding: 0,
                  contentPadding: EdgeInsets.only(left: 12.w, right: 12.w),
                  title: Container(
                      padding: EdgeInsets.only(top: 8.w, bottom: 8.w),
                      width: 182.w,
                      child: UiText.text(
                        address,
                        context.colorScheme.onPrimary,
                        12.sp,
                        fontWeight: FontWeight.w500,
                        textAlign: TextAlign.start,
                        maxLines: 2,
                        height: 1.3,
                      )),
                  trailing: isCopy
                      ? Assets.images_icons_ic_arrow_selected.svg(
                          width: 16.w,
                          height: 16.w,
                        )
                      : Assets.images_icons_ic_copy.svg(
                          width: 16.w,
                          height: 16.w,
                        ),
                  onTap: () {
                    Clipboard.setData(ClipboardData(text: address));
                    setState(() {
                      isCopy = true;
                    });
                  },
                ),
              ),
              UiSizeBox.gapVertical(12.w),
              TipWidget(
                tip: context.text.profile_transfer_contract_information_content,
              ),
            ],
          );
        },
      ),
      bottomWidget: UiSize.screenPaddingHorizontal(
        UiButton.btnOfStyle1(
          context,
          onPressed: () => onTap?.call(EventStatus.iUnderstand),
          title: context.text.profile_transfer_i_understand,
        ),
      ),
    );
  }
}
