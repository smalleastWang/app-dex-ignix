import 'dart:async';

import 'package:ignix/core/env.dart';
import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/core/utils/widget_utils.dart';
import 'package:ignix/domain/user/entities/account_info.dart';
import 'package:ignix/domain/user/entities/rebate_info_item.dart';
import 'package:ignix/generated/assets.gen.dart';
import 'package:ignix/ui/common/shared/ui_button.dart';
import 'package:ignix/ui/common/shared/ui_size_box.dart';
import 'package:ignix/ui/common/shared/ui_text.dart';
import 'package:ignix/ui/common/utils/string_utils.dart';
import 'package:ignix/ui/routes/app_routes.dart';
import 'package:ignix/ui/settings/bloc/account_bloc.dart';
import 'package:ignix/ui/settings/bloc/account_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:share_plus/share_plus.dart';
import 'package:toastification/toastification.dart';

import '../bloc/referrals_bloc.dart';
import '../bloc/referrals_state.dart';
import '../sheet/bind_inviter_code_sheet.dart';
import '../sheet/referral_qr_code_share_sheet.dart';

class HeaderWidget extends StatefulWidget {
  const HeaderWidget({super.key});

  @override
  State<StatefulWidget> createState() => _HeaderWidgetState();
}

class _HeaderWidgetState extends State<HeaderWidget> {
  bool _isCopyCode = false;

  bool _isCopyLink = false;

  Timer? _timerCopyCode;

  Timer? _timerCopyLink;

  Timer? _timerCopyCode2;

  final GlobalKey previewContainer = GlobalKey();

  @override
  void dispose() {
    _timerCopyCode?.cancel();
    _timerCopyLink?.cancel();
    _timerCopyCode2?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocSelector<AccountBloc, AccountState, AccountInfo>(
        selector: (state) => state.accountInfo,
        builder: (context, accountInfo) {
          return BlocSelector<ReferralsBloc, ReferralsState, RebateInfoItem>(
              selector: (state) => state.rebateInfo,
              builder: (context, rebateInfo) {
                return Stack(
                  children: [
                    _bulidQr(),
                    Container(
                      color: context.themeColors.background,
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              children: [
                                // UiSizeBox.gapVertical(12.w),
                                Row(
                                  children: [
                                    _bulidInfoItem(
                                      context,
                                      title: context.text.referrals_your_referral_code,
                                      content: accountInfo.inviteCode ?? "",
                                      isCopy: _isCopyCode,
                                      onTap: () {
                                        Clipboard.setData(ClipboardData(text: accountInfo.inviteCode ?? ""));
                                        _timerCopyCode?.cancel();
                                        _timerCopyCode = Timer(Duration(seconds: 3), () {
                                          setState(() {
                                            _isCopyCode = false;
                                          });
                                        });
                                        setState(() {
                                          _isCopyCode = true;
                                        });
                                      },
                                    ),
                                    _bulidInfoItem(
                                      context,
                                      title: context.text.referrals_your_referral_link,
                                      content: "${Env.webSurfUrl}?r=${accountInfo.inviteCode}",
                                      isCopy: _isCopyLink,
                                      onTap: () {
                                        Clipboard.setData(
                                            ClipboardData(text: "${Env.webSurfUrl}?r=${accountInfo.inviteCode}"));
                                        _timerCopyLink?.cancel();
                                        _timerCopyLink = Timer(Duration(seconds: 3), () {
                                          setState(() {
                                            _isCopyLink = false;
                                          });
                                        });
                                        setState(() {
                                          _isCopyLink = true;
                                        });
                                      },
                                    ),
                                  ],
                                ),
                                UiSizeBox.gapVertical(12.w),
                                Row(
                                  children: [
                                    _bulidInfoItem(
                                      context,
                                      title: context.text.referrals_your_referral_qr_code,
                                      isHiddenCopy: true,
                                      isHiddenQrCode: false,
                                      onTap: () => ReferralQrCodeShareSheet.show(context),
                                    ),
                                      rebateInfo.inviterId.toDouble < 1
                                          ? _bulidInfoItem(
                                              context,
                                              title: context.text.referrals_my_inviter,
                                              content: context.text.referrals_bindable,
                                              isHiddenIconOfContent: false,
                                              isHiddenCopy: true,
                                              onTap: () => BindInviterCodeSheet.show(context),
                                            )
                                          : _bulidInfoItem(
                                              context,
                                              title: context.text.referrals_my_inviter,
                                              content: rebateInfo.inviterId,
                                              isHiddenCopy: true,
                                              isHiddenIconOfContent: false,
                                              onTap: () => BindInviterCodeSheet.show(context),
                                            ),
                                  ],
                                ),
                                UiSizeBox.gapVertical(12.w),
                                Row(
                                  children: [
                                    UiButton.btnOfStyle1(
                                      context,
                                      width: 116.w,
                                      onPressed: () async {
                                        try {
                                          await Share.shareXFiles(
                                            [XFile(await WidgetUtils.widgetToImageGetFilePath(previewContainer))],
                                          );
                                        } catch (error) {
                                          if (!context.mounted) return;

                                          toastification.show(
                                            context: context,
                                            type: ToastificationType.error,
                                            style: ToastificationStyle.flatColored,
                                            title: Text(context.text.trade_share_position_share_failed),
                                            alignment: Alignment.topCenter,
                                            autoCloseDuration: const Duration(seconds: 4),
                                            borderRadius: BorderRadius.circular(12.0),
                                          );
                                        }
                                      },
                                      title: context.text.referrals_share_now,
                                    ),
                                    UiSizeBox.gapHorizontal(8.w),
                                    UiButton.btnOfStyle1(
                                      context,
                                      width: 116.w,
                                      onPressed: () async {
                                        WebviewScreenRoute(uri: Uri.parse('https://ignix.gitbook.io/ignix-docs/group-2/referral-program')).push(context);
                                      },
                                      title: context.text.referrals_look_rule,
                                    ),
                                  ],
                                )
                                
                              ],
                            ),
                          ),
                          context.themeImgStyles.referralsBkg.image(width: 103.w, height: 145.w),
                        ],
                      ),
                    ),
                  ],
                );
              });
        });
  }

  Widget _bulidInfoItem(
    BuildContext context, {
    required String title,
    String? content,
    bool isHiddenQrCode = true,
    bool isHiddenIconOfContent = true,
    bool isHiddenCopy = false,
    bool? isCopy = false,
    GestureTapCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: SizedBox(
        width: 120.w,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            UiText.text(
              title,
              context.colorScheme.onSecondary,
              10.sp,
              fontWeight: FontWeight.w500,
            ),
            UiSizeBox.gapVertical(6.w),
            Row(
              children: [
                if (content != null) ...[
                  ConstrainedBox(
                    constraints: BoxConstraints(
                      maxWidth: isHiddenIconOfContent ? 90.w : context.show2Width,
                    ),
                    child: UiText.text(
                      content,
                      context.colorScheme.onPrimary,
                      12.sp,
                      fontWeight: FontWeight.w600,
                      textAlign: TextAlign.start,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                    ),
                  ),
                  UiSizeBox.gapHorizontal(6.w),
                ],
                if (isHiddenCopy && !isHiddenIconOfContent)
                  Assets.images_icons_ic_edit.svg(
                    width: 16.w,
                    height: 16.w,
                    colorFilter: ColorFilter.mode(context.colorScheme.onPrimary, BlendMode.srcIn),
                  ),
                if (!isHiddenCopy) ...[
                  // UiSizeBox.gapHorizontal(6.w),
                  isCopy == true
                      ? Assets.images_icons_ic_arrow_selected.svg(
                          width: 16.w,
                          height: 16.w,
                        )
                      : Assets.images_icons_ic_copy.svg(
                          width: 16.w,
                          height: 16.w,
                        ),
                ],
                if (!isHiddenQrCode) ...[
                  // UiSizeBox.gapHorizontal(6.w),
                  Assets.images_icons_ic_qr_code.svg(
                    width: 24.w,
                    height: 24.w,
                    colorFilter: ColorFilter.mode(context.colorScheme.onPrimary, BlendMode.srcIn),
                  ),
                ],
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget _bulidQr() {
    return BlocBuilder<ReferralsBloc, ReferralsState>(
      builder: (context, state) {
        return RepaintBoundary(
            key: previewContainer,
            child: Stack(
              alignment: Alignment.center,
              children: [
                QrImageView(
                  version: QrVersions.auto,
                  backgroundColor: Colors.white,
                  data: "${Env.webSurfUrl}?r=${state.rebateInfo.inviteCode}",
                  size: 100.w,
                  errorCorrectionLevel: QrErrorCorrectLevel.H,
                  embeddedImage: Assets.images_ic_launcher_ic_launcher.provider(),
                  embeddedImageStyle: QrEmbeddedImageStyle(
                    size: Size(24.w, 24.w),
                    color: context.themeColors.background,
                  ),
                ),
                Positioned(
                  child: Container(
                    width: 20.w,
                    height: 20.w,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(3.w),
                      image: DecorationImage(
                        image: AssetImage(Assets.images_ic_launcher_ic_launcher.path),
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                ),
              ],
            ));
      },
    );
  }
}
