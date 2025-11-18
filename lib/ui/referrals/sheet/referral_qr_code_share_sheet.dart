import 'package:ignix/core/env.dart';
import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/core/utils/widget_utils.dart';
import 'package:ignix/generated/assets.gen.dart';
import 'package:ignix/generated/colors.gen.dart';
import 'package:ignix/ui/common/shared/ui_button.dart';
import 'package:ignix/ui/common/shared/ui_show_modal_bottom_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:share_plus/share_plus.dart';
import 'package:toastification/toastification.dart';

import '../bloc/referrals_bloc.dart';
import '../bloc/referrals_event.dart';
import '../bloc/referrals_state.dart';

class ReferralQrCodeShareSheet {
  static void show(BuildContext context) {
    return ReferralQrCodeShareSheet()._show(context);
  }

  final GlobalKey previewContainer = GlobalKey();

  void _show(BuildContext context) {
    return UiShowModalBottomSheet.show(
      context,
      title: context.text.referrals_referral_qr_code,
      centerWidget: BlocProvider.value(
        value: context.read<ReferralsBloc>()..add(ReferralsEvent.initialReferralCode()),
        child: _buildHeaderOfInfo(context),
      ),
      // bottomWidget: _bulidBottomOfBtn(context),
      height: 348.w,
    );
  }

  Widget _buildHeaderOfInfo(BuildContext context) {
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
                  data: "${Env.webSurfUrl}?r=${state.rebateInfo.referralCode}",
                  size: 200.w,
                  errorCorrectionLevel: QrErrorCorrectLevel.H,
                  embeddedImage: Assets.images_ic_launcher_ic_launcher.provider(),
                  embeddedImageStyle: QrEmbeddedImageStyle(
                    size: Size(48.w, 48.w),
                    color: ColorName.white,
                  ),
                ),
                Positioned(
                  child: Container(
                    width: 40.w,
                    height: 40.w,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(6.w),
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

  Widget _bulidBottomOfBtn(BuildContext context) {
    return UiButton.btnOfStyle1(context, title: context.text.trade_position_detail_share, height: 42.w, onPressed: () async {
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
    });
  }
}
