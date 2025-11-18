import 'package:ignix/core/di/injection_locator.dart';
import 'package:ignix/core/env.dart';
import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/core/extensions/image_ext.dart';
import 'package:ignix/core/extensions/string_ext.dart';
import 'package:ignix/core/utils/number_utils.dart';
import 'package:ignix/core/utils/order_way_utils.dart';
import 'package:ignix/core/utils/widget_utils.dart';
import 'package:ignix/domain/user/usecase/get_account_info_use_case.dart';
import 'package:ignix/generated/assets.gen.dart';
import 'package:ignix/generated/colors.gen.dart';
import 'package:ignix/ui/common/shared/ui_bottom_sheet.dart';
import 'package:ignix/ui/common/shared/ui_size_box.dart';
import 'package:ignix/ui/common/utils/string_utils.dart';
import 'package:ignix/ui/common/widgets/price_text.dart';
import 'package:ignix/ui/settings/bloc/account_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_gallery_saver_plus/image_gallery_saver_plus.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:share_plus/share_plus.dart';
import 'package:toastification/toastification.dart';

enum SharePositionMode {
  activePosition,
  executedPrice;
}

class SharePositionBottomSheet extends StatefulWidget {
  static void show({
    required BuildContext context,
    required SharePositionMode mode,
    required String username,
    required String pairId,
    required String pairLogo,
    required String coinCode,
    required String coinLogo,
    required String symbol,
    required String coinName,
    required String leverage,
    required int orderWay,
    required String indexPrice,
    required String entryPrice,
    required String roi,
  }) {
    UiBottomSheet.showBottomSheet(
      context: context,
      title: context.text.trade_share_position_pnl_share,
      child: SharePositionBottomSheet(
        mode: mode,
        username: username,
        pairId: pairId,
        pairLogo: pairLogo,
        coinCode: coinCode,
        coinLogo: coinLogo,
        symbol: symbol,
        coinName: coinName,
        leverage: leverage,
        orderWay: orderWay,
        indexPrice: indexPrice,
        entryPrice: entryPrice,
        roi: roi,
      ),
      fixedHeight: 620.w,
    );
  }

  final SharePositionMode mode;
  final String username;
  final String pairId;
  final String pairLogo;
  final String coinCode;
  final String coinLogo;
  final String symbol;
  final String coinName;
  final String leverage;
  final int orderWay;
  final String indexPrice;
  final String entryPrice;
  final String roi;

  const SharePositionBottomSheet({
    super.key,
    required this.mode,
    required this.username,
    required this.pairId,
    required this.pairLogo,
    required this.coinCode,
    required this.coinLogo,
    required this.symbol,
    required this.coinName,
    required this.leverage,
    required this.orderWay,
    required this.indexPrice,
    required this.entryPrice,
    required this.roi,
  });

  @override
  State<StatefulWidget> createState() => _SharePositionBottomSheetState();
}

class _SharePositionBottomSheetState extends State<SharePositionBottomSheet> {
  final GlobalKey previewContainer = GlobalKey();

  @override
  Widget build(BuildContext context) {
    final referralCode = context.read<AccountBloc>().state.accountInfo.referralCode;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RepaintBoundary(
          key: previewContainer,
          child: SizedBox(
            height: 442.w,
            child: Column(
              children: [
                Container(
                  color: ColorName.black,
                  padding: EdgeInsets.only(left: 16.w, top: 24.w, right: 16.w, bottom: 20.w),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Assets.images_icons_ic_share_position_logo.svg(width: 105.w, height: 21.w),
                          Spacer(),
                          StringUtils.getUtcFormatedDateString()
                              .toText(context.colorScheme.onSecondary, 10.w, fontWeight: FontWeight.w400),
                        ],
                      ),
                      UiSizeBox.gapVertical(24.w),
                      Stack(
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    // logo / symbol / side / leverage
                                    Row(
                                      crossAxisAlignment: CrossAxisAlignment.center,
                                      children: [
                                        widget.pairLogo.toImage(width: 32.w, height: 32.w, isCircle: true),
                                        UiSizeBox.gapHorizontal(8.w),
                                        "${widget.symbol}/${widget.coinName}"
                                            .toText(ColorName.white, 20.sp, fontWeight: FontWeight.w600),
                                        UiSizeBox.gapHorizontal(8.w),
                                        (OrderWayUtils.isLongByType(widget.orderWay)
                                                ? context.text.trade_share_position_long
                                                : context.text.trade_share_position_short)
                                            .toText(
                                          OrderWayUtils.isLongByType(widget.orderWay)
                                              ? context.themeColors.main
                                              : context.themeColors.red,
                                          14.sp,
                                          fontWeight: FontWeight.w500,
                                        ),
                                        UiSizeBox.gapHorizontal(2.w),
                                        "${widget.leverage}x".toText(
                                          OrderWayUtils.isLongByType(widget.orderWay)
                                              ? context.themeColors.main
                                              : context.themeColors.red,
                                          14.sp,
                                          fontWeight: FontWeight.w500,
                                        )
                                      ],
                                    ),
                                    UiSizeBox.gapVertical(18.w),

                                    // UserName
                                    context.text.trade_position_share_username
                                        .toText(ColorName.ffb1b5c3, 14.sp, fontWeight: FontWeight.w500),
                                    UiSizeBox.gapVertical(12.w),
                                    widget.username.toText(ColorName.white, 14.sp, fontWeight: FontWeight.w500),
                                    UiSizeBox.gapVertical(18.w),

                                    // collateral type
                                    context.text.trade_position_share_collateral_type
                                        .toText(ColorName.ffb1b5c3, 14.sp, fontWeight: FontWeight.w500),
                                    UiSizeBox.gapVertical(12.w),
                                    Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        widget.coinLogo.toImage(width: 16.w, height: 16.w, isCircle: true),
                                        UiSizeBox.gapHorizontal(8.w),
                                        widget.coinName.toText(ColorName.white, 14.sp, fontWeight: FontWeight.w500),
                                      ],
                                    ),
                                    UiSizeBox.gapVertical(18.w),

                                    // ROE%
                                    context.text.trade_position_share_roe
                                        .toText(ColorName.ffb1b5c3, 14.sp, fontWeight: FontWeight.w500),
                                    UiSizeBox.gapVertical(12.w),
                                    "${NumberUtils.isGreaterThanZero(widget.roi) ? "+" : ""}${NumberUtils.formatFixed(widget.roi)}%"
                                        .toText(
                                      NumberUtils.isGreaterThanZero(widget.roi)
                                          ? context.themeColors.main
                                          : context.themeColors.red,
                                      24.sp,
                                      fontWeight: FontWeight.w600,
                                    ),
                                    UiSizeBox.gapVertical(18.w),

                                    // entry price / (exit price / current price)
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              context.text.trade_share_position_entry_price
                                                  .toText(ColorName.ffb1b5c3, 14.sp, fontWeight: FontWeight.w400),
                                              UiSizeBox.gapVertical(12.w),
                                              PriceText(
                                                widget.pairId,
                                                widget.entryPrice,
                                                color: ColorName.white,
                                                fontSize: 14.sp,
                                                fontWeight: FontWeight.w500,
                                                enablePrecisionOptimization: true,
                                                priceMode: PriceMode.price,
                                              ),
                                            ],
                                          ),
                                        ),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              (widget.mode == SharePositionMode.activePosition
                                                      ? context.text.trade_share_position_current_price
                                                      : context.text.trade_share_position_execution_price)
                                                  .toText(ColorName.ffb1b5c3, 14.sp, fontWeight: FontWeight.w400),
                                              UiSizeBox.gapVertical(12.w),
                                              PriceText(
                                                widget.pairId,
                                                widget.indexPrice,
                                                color: ColorName.white,
                                                fontSize: 14.sp,
                                                fontWeight: FontWeight.w500,
                                                enablePrecisionOptimization: true,
                                                priceMode: PriceMode.price,
                                              ),
                                            ],
                                          ),
                                        ),
                                        Spacer()
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),

                          // share icon positioned at bottom right
                          Positioned(
                            bottom: 0,
                            right: 0,
                            child: Assets.images_icons_ic_trade_position_share.svg(width: 106.w, height: 150.w),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                // referral code
                Container(
                  height: 75.w,
                  padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.w),
                  color: ColorName.white,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            "${context.text.trade_share_position_referral_code} $referralCode"
                                .toText(ColorName.black, 16.sp, fontWeight: FontWeight.w500),
                            RichText(
                              text: TextSpan(
                                style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w500),
                                children: [
                                  TextSpan(
                                    text: context.text.trade_share_position_trade_with_0_fees_on_surf_1,
                                    style: TextStyle(color: ColorName.ffb1b5c3),
                                  ),
                                  TextSpan(
                                    text: context.text.trade_share_position_trade_with_0_fees_on_surf_2,
                                    style: TextStyle(color: context.themeColors.main),
                                  ),
                                  TextSpan(
                                    text: context.text.trade_share_position_trade_with_0_fees_on_surf_3,
                                    style: TextStyle(color: ColorName.ffb1b5c3),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      QrImageView(
                        padding: EdgeInsets.zero,
                        version: QrVersions.auto,
                        backgroundColor: Colors.white,
                        data: "${Env.webSurfUrl}?r=$referralCode",
                        size: 60.w,
                        errorCorrectionLevel: QrErrorCorrectLevel.H,
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
        UiSizeBox.gapVertical(16.w),
        Row(
          children: [
            Expanded(
              child: SizedBox(
                height: 42.w,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: context.themeColors.btnBgCancel,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.w)),
                  ),
                  onPressed: () async {
                    try {
                      await Share.shareXFiles([
                        XFile(await WidgetUtils.widgetToImageGetFilePath(previewContainer,
                            fileName: "${widget.pairId}_${widget.coinCode}_${DateTime.now().microsecond}.png"))
                      ], fileNameOverrides: [
                        "${widget.pairId}_${widget.coinCode}_${DateTime.now().microsecond}.png"
                      ]);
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
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Assets.images_icons_ic_share.svg(
                        width: 16.w,
                        height: 16.w,
                        colorFilter: ColorFilter.mode(context.themeColors.icon, BlendMode.srcIn),
                      ),
                      UiSizeBox.gapHorizontal(8.w),
                      context.text.trade_share_position_share_image
                          .toText(context.themeColors.btnTextCancel, 14.sp, fontWeight: FontWeight.w600),
                    ],
                  ),
                ),
              ),
            ),
            UiSizeBox.gapHorizontal(16.w),
            Expanded(
              child: SizedBox(
                height: 42.w,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: context.themeColors.btnBgCancel,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.w)),
                  ),
                  onPressed: () async {
                    _onPermissionCheckAndSave(
                      context: context,
                      onSave: () async {
                        ImageGallerySaverPlus.saveFile(
                          await WidgetUtils.widgetToImageGetFilePath(previewContainer),
                        );
                        toastification.show(
                          context: context,
                          type: ToastificationType.success,
                          style: ToastificationStyle.flatColored,
                          title: Text(context.text.trade_share_position_download_image_success),
                          alignment: Alignment.topCenter,
                          autoCloseDuration: const Duration(seconds: 4),
                          borderRadius: BorderRadius.circular(12.0),
                        );
                      },
                      onPermissionDenied: () {
                        toastification.show(
                          context: context,
                          type: ToastificationType.error,
                          style: ToastificationStyle.flatColored,
                          title: Text(context.text.trade_share_position_download_image_permission_denied),
                          alignment: Alignment.topCenter,
                          autoCloseDuration: const Duration(seconds: 4),
                          borderRadius: BorderRadius.circular(12.0),
                        );
                      },
                    );
                  },
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Assets.images_icons_ic_trade_share_position_download_image.svg(
                        width: 16.w,
                        height: 16.w,
                        colorFilter: ColorFilter.mode(context.themeColors.icon, BlendMode.srcIn),
                      ),
                      UiSizeBox.gapHorizontal(8.w),
                      context.text.trade_share_position_download
                          .toText(context.themeColors.btnTextCancel, 14.sp, fontWeight: FontWeight.w600),
                    ],
                  ),
                ),
              ),
            )
          ],
        )
      ],
    );
  }

  void _onPermissionCheckAndSave({
    required BuildContext context,
    required Function() onSave,
    required Function() onPermissionDenied,
  }) async {
    PermissionStatus permission = await Permission.storage.status;
    if (permission.isPermanentlyDenied) {
      onPermissionDenied();
    } else if (permission.isGranted) {
      onSave();
    } else if (permission.isDenied) {
      PermissionStatus status = await Permission.storage.request();
      if (status.isGranted) {
        onSave();
      } else if (status.isPermanentlyDenied) {
        onPermissionDenied();
      } else {
        onPermissionDenied();
      }
    }
  }
}
