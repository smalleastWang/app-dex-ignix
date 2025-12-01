import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/core/extensions/image_ext.dart';
import 'package:ignix/core/utils/order_way_utils.dart';
import 'package:ignix/generated/assets.gen.dart';
import 'package:ignix/generated/colors.gen.dart';
import 'package:ignix/ui/common/shared/ui_size_box.dart';
import 'package:ignix/ui/common/shared/ui_text.dart';
import 'package:ignix/ui/common/widgets/price_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ignix/ui/trade/widget/k_line/types/candlestick_style_type.dart';

class SurfCardDataRow {
  String? coinName;
  String? title;
  String? logo;
  double? logoSize;
  OrderWay? orderWay;
  String? pairId;
  String? titleValue;
  double? fontSize;
  Color? fontColor;
  FontWeight? fontWeight;
  bool? needDollarSymbol;
  PriceMode? priceTitleMode;
  bool? isCopy;
  VoidCallback? onCopy;
  bool? isTip;
  VoidCallback? onTip;

  SurfCardDataRow({
    this.coinName,
    this.title,
    this.logo,
    this.logoSize,
    this.orderWay,
    this.pairId,
    this.titleValue,
    this.fontSize,
    this.fontColor,
    this.fontWeight,
    this.needDollarSymbol,
    this.priceTitleMode,
    this.isCopy,
    this.onCopy,
    this.isTip,
    this.onTip,
  });
}

class UiLayerDateCell {
  static Widget layerCardOfDataCell({
    required BuildContext context,
    int crossAxisCount = 3,
    double? width,
    bool isHiddenBox = false,
    EdgeInsets? padding,
    required List<SurfCardDataRow> list,
  }) {
    return Container(
      width: width,
      decoration: isHiddenBox
          ? null
          : BoxDecoration(
              color: context.themeColors.background,
              borderRadius: BorderRadius.circular(16.w),
              border: Border.all(
                color: context.colorScheme.secondary,
                width: 1.w,
              ),
            ),
      padding: padding ?? EdgeInsets.only(left: 14.w, right: 14.w, top: 12.w, bottom: 12.w),
      child: Wrap(
        spacing: 0,
        runSpacing: 0,
        alignment: WrapAlignment.spaceBetween,
        runAlignment: WrapAlignment.spaceBetween,
        children: list.asMap().entries.map((item) {
          final value = crossAxisCount == 2
              ? (width! - 28.w) / 2 - crossAxisCount
              : ((width! - 28.w) / (crossAxisCount + 0.5)) - crossAxisCount;
          final tmpWidth = crossAxisCount == 2 ? value : (item.key % crossAxisCount == 0 ? value * 1.5 : value);
          final isLast = item.key % crossAxisCount == (crossAxisCount - 1);
          final tmpTitleWidth = tmpWidth - ((item.value.logo != null ? (item.value.logoSize ?? 20.w) : 0) + 4.w + 1);
          bool hasCopy = false;

          return SizedBox(
            width: tmpWidth,
            height: 38.w,
            child: Column(
              crossAxisAlignment: isLast ? CrossAxisAlignment.end : CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                UiText.text(
                  item.value.title ?? "",
                  item.value.fontColor ?? context.colorScheme.onSecondary,
                  item.value.fontSize ?? 10.sp,
                  fontWeight: item.value.fontWeight ?? FontWeight.w500,
                  height: 1.3.w,
                ),
                UiSizeBox.gapVertical(4.w),
                Row(
                  mainAxisAlignment: isLast ? MainAxisAlignment.end : MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    if (item.value.logo != null) ...[
                      item.value.logo!.toImage(
                        width: item.value.logoSize ?? 20.w,
                        height: item.value.logoSize ?? 20.w,
                        borderRadius: (item.value.logoSize ?? 20.w) * 0.5,
                        placeholderTitle: item.value.titleValue,
                      ),
                      UiSizeBox.gapHorizontal(4.w),
                    ],
                    if (item.value.coinName != null)
                      UiText.text(
                        item.value.coinName ?? "",
                        context.colorScheme.onPrimary,
                        12.sp,
                        fontWeight: FontWeight.w600,
                        textAlign: TextAlign.start,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),

                    // 2、长 4 跌
                    if (item.value.orderWay != null && OrderWayUtils.isLong(item.value.orderWay!)) ...[
                      UiSizeBox.gapHorizontal(4.w),
                      Assets.images_icons_ic_chevrons_up.svg(
                        width: 16.w,
                        height: 16.w,
                        fit: BoxFit.contain,
                      ),
                    ],
                    if (item.value.orderWay != null && OrderWayUtils.isShort(item.value.orderWay!)) ...[
                      UiSizeBox.gapHorizontal(4.w),
                      Assets.images_icons_ic_chevrons_down.svg(
                        width: 16.w,
                        height: 16.w,
                        fit: BoxFit.contain,
                      ),
                    ],
                    if (item.value.pairId != null)
                      SizedBox(
                        width: tmpTitleWidth,
                        height: item.value.logoSize ?? 16.w,
                        child: Align(
                          alignment: isLast ? Alignment.centerRight : Alignment.centerLeft,
                          child: PriceText(
                            item.value.pairId,
                            item.value.titleValue ?? "",
                            priceMode: item.value.priceTitleMode,
                            fontSize: item.value.fontSize ?? 12.sp,
                            fontWeight: item.value.fontWeight ?? FontWeight.w600,
                            textAlign: isLast ? TextAlign.end : TextAlign.start,
                            needDollarSymbol: item.value.needDollarSymbol,
                            color: item.value.fontColor,
                            width: tmpTitleWidth,
                          ),
                        ),
                      ),
                    if (item.value.pairId == null && item.value.titleValue != null)
                      SizedBox(
                        width: item.value.isTip == true
                            ? null
                            : item.value.isCopy == true
                                ? 100.w
                                : tmpTitleWidth,
                        height: item.value.logoSize ?? 16.w,
                        child: Align(
                          alignment: isLast ? Alignment.centerRight : Alignment.centerLeft,
                          child: UiText.text(
                            item.value.titleValue ?? "",
                            item.value.fontColor ??
                                ((item.value.titleValue ?? "").startsWith("-")
                                    ? context.colorScheme.error
                                    : (item.value.titleValue ?? "").startsWith("+")
                                        ? context.colorScheme.primary
                                        : context.colorScheme.onPrimary),
                            item.value.fontSize ?? 12.sp,
                            fontWeight: item.value.fontWeight ?? FontWeight.w600,
                            textAlign: isLast ? TextAlign.end : TextAlign.start,
                          ),
                        ),
                      ),
                    if (item.value.isCopy == true)
                      StatefulBuilder(
                        builder: (BuildContext context, StateSetter setState) {
                          return InkWell(
                            onTap: () {
                              if (item.value.onCopy != null) {
                                item.value.onCopy?.call();
                                Future.delayed(const Duration(seconds: 5)).then((value) {
                                  if (context.mounted) {
                                    setState(() {
                                      hasCopy = false;
                                    });
                                  }
                                });
                                setState(() {
                                  hasCopy = true;
                                });
                              }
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
                          );
                        },
                      ),
                    if (item.value.isTip == true) ...[
                      UiSizeBox.gapHorizontal(4.w),
                      InkWell(
                        onTap: item.value.onTip,
                        child: context.themeImgStyles.tipSvg.svg(
                          fit: BoxFit.contain,
                          width: 16.w,
                          height: 16.w,
                        ),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  static Widget layerGeneralOfDataCell(
    BuildContext context, {
    SvgGenImage? assetsLogo,
    String? logo,
    String? title,
    String? titlePre,
    String? subTitle,
    String? subTitlePre,
    String? subTitleUnit,
    String? pairId,
    String? pairTitle,
    String? pairSubTitle,
    double? logoSize,
    double? titleWidth,
    double? titleFontSize,
    Color? titleFontColor,
    FontWeight? titleFontWeight,
    TextAlign? titleTextAlign,
    bool? titleNeedDollarSymbol,
    PriceMode? priceTitleMode,
    double? subTitleWidth,
    double? subTitleFontSize,
    Color? subTitleFontColor,
    FontWeight? subTitleFontWeight,
    TextAlign? subTitleTextAlign,
    bool? subTitleNeedDollarSymbol,
    PriceMode? pairSubTitleMode,
    MainAxisAlignment mainAxisAlignment = MainAxisAlignment.start,
    bool isCopy = false,
    VoidCallback? onCopy,
    VoidCallback? onTap,
    VoidCallback? onLogoTap,
    double? height,
  }) {
    bool hasCopy = false;

    if (titleWidth != null && titleTextAlign == null) {
      titleTextAlign = TextAlign.start;
    }
    if (subTitleWidth != null && subTitleTextAlign == null) {
      subTitleTextAlign = TextAlign.start;
    }

    return InkWell(
      onTap: onTap,
      child: SizedBox(
        width: double.infinity,
        height: height ?? 60.w,
        child: Row(
          mainAxisAlignment: mainAxisAlignment,
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            if (assetsLogo != null) ...[
              InkWell(
                onTap: () => onLogoTap?.call(),
                child: assetsLogo.svg(
                  width: logoSize ?? 28.w,
                  height: logoSize ?? 28.w,
                ),
              ),
              UiSizeBox.gapHorizontal(8.w),
            ],
            if (logo != null) ...[
              logo.toImage(
                width: logoSize ?? 28.w,
                height: logoSize ?? 28.w,
                borderRadius: 14.w,
                placeholderTitle: title,
              ),
              UiSizeBox.gapHorizontal(4.w),
            ],
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment:
                  mainAxisAlignment == MainAxisAlignment.start ? CrossAxisAlignment.start : CrossAxisAlignment.end,
              mainAxisSize: MainAxisSize.min,
              children: [
                if (!isCopy) ...[
                  if (pairId != null && pairTitle != null)
                    titlePre != null
                        ? Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              UiText.text(
                                titlePre,
                                titleFontColor ?? context.colorScheme.onPrimary,
                                titleFontSize ?? 12.sp,
                                fontWeight: titleFontWeight ?? FontWeight.w500,
                                textAlign: titleTextAlign ?? TextAlign.center,
                              ),
                              SizedBox(
                                width: titleWidth,
                                height: 18.w,
                                child: Align(
                                  alignment: mainAxisAlignment == MainAxisAlignment.start
                                      ? Alignment.centerLeft
                                      : Alignment.centerRight,
                                  child: PriceText(
                                    pairId,
                                    pairTitle,
                                    priceMode: priceTitleMode,
                                    fontSize: titleFontSize ?? 12.sp,
                                    fontWeight: titleFontWeight ?? FontWeight.w500,
                                    width: titleWidth,
                                    textAlign: titleTextAlign,
                                    needDollarSymbol: titleNeedDollarSymbol,
                                    color: titleFontColor,
                                  ),
                                ),
                              ),
                            ],
                          )
                        : SizedBox(
                            width: titleWidth,
                            height: 18.w,
                            child: Align(
                              alignment: mainAxisAlignment == MainAxisAlignment.start
                                  ? Alignment.centerLeft
                                  : Alignment.centerRight,
                              child: PriceText(
                                pairId,
                                pairTitle,
                                priceMode: priceTitleMode,
                                fontSize: titleFontSize ?? 12.sp,
                                fontWeight: titleFontWeight ?? FontWeight.w500,
                                width: titleWidth,
                                textAlign: titleTextAlign,
                                needDollarSymbol: titleNeedDollarSymbol,
                                color: titleFontColor,
                              ),
                            ),
                          ),
                  if (title != null)
                    SizedBox(
                      width: titleWidth,
                      height: 18.w,
                      child: Align(
                        alignment:
                            mainAxisAlignment == MainAxisAlignment.start ? Alignment.centerLeft : Alignment.centerRight,
                        child: pairId != null
                            ? PriceText(
                                pairId,
                                title,
                                fontSize: titleFontSize ?? 14.sp,
                                fontWeight: titleFontWeight ?? FontWeight.w500,
                                width: titleWidth,
                                textAlign: titleTextAlign,
                                needDollarSymbol: titleNeedDollarSymbol,
                                color: titleFontColor,
                              )
                            : UiText.text(
                                title,
                                titleFontColor ??
                                    (title.startsWith("-")
                                        ? context.colorScheme.error
                                        : title.startsWith("+")
                                            ? context.colorScheme.primary
                                            : context.colorScheme.onPrimary),
                                titleFontSize ?? 12.sp,
                                fontWeight: titleFontWeight ?? FontWeight.w600,
                                textAlign: titleTextAlign ?? TextAlign.center,
                              ),
                      ),
                    ),
                ],
                if (isCopy)
                  SizedBox(
                    height: 16.w,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        SizedBox(
                          width: titleWidth ?? 69.w,
                          child: UiText.text(
                            "$title",
                            titleFontColor ??
                                ("$title".startsWith("-")
                                    ? context.colorScheme.error
                                    : "$title".startsWith("+")
                                        ? context.colorScheme.primary
                                        : context.colorScheme.onPrimary),
                            titleFontSize ?? 12.sp,
                            fontWeight: titleFontWeight ?? FontWeight.w500,
                            textAlign: titleTextAlign ?? TextAlign.center,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        UiSizeBox.gapHorizontal(4.w),
                        StatefulBuilder(
                          builder: (BuildContext context, StateSetter setState) {
                            return InkWell(
                              onTap: () {
                                if (onCopy != null) {
                                  onCopy.call();
                                  // } else {
                                  Future.delayed(const Duration(seconds: 5)).then((value) {
                                    if (context.mounted) {
// 确保 Widget 未销毁
                                      setState(() {
                                        hasCopy = false;
                                      });
                                    }
                                  });
                                  setState(() {
                                    hasCopy = true;
                                  });
                                }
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
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                if (pairId != null && pairSubTitle != null) ...[
                  UiSizeBox.gapVertical(6.w),
                  subTitlePre != null || subTitleUnit != null
                      ? Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            if (subTitlePre != null)
                              ConstrainedBox(
                                constraints: BoxConstraints(
                                  maxWidth: ((subTitleWidth ?? context.show3Width) - 5.w) * 0.2,
                                ),
                                child: UiText.text(
                                  subTitlePre,
                                  subTitleFontColor ?? context.colorScheme.onPrimary,
                                  titleFontSize ?? 12.sp,
                                  fontWeight: subTitleFontWeight ?? FontWeight.w500,
                                  textAlign: subTitleTextAlign ?? TextAlign.center,
                                ),
                              ),
                            PriceText(
                              pairId,
                              pairSubTitle,
                              priceMode: pairSubTitleMode,
                              fontSize: subTitleFontSize ?? 12.sp,
                              fontWeight: subTitleFontWeight ?? FontWeight.w500,
                              width: ((subTitleWidth ?? context.show3Width) - 5.w) *
                                  (subTitlePre != null && subTitleUnit != null ? 0.5 : 0.7),
                              textAlign: subTitleTextAlign,
                              needDollarSymbol: subTitleNeedDollarSymbol,
                              color: subTitleFontColor,
                            ),
                            if (subTitleUnit != null) ...[
                              UiSizeBox.gapHorizontal(4.w),
                              ConstrainedBox(
                                constraints: BoxConstraints(
                                  maxWidth: ((subTitleWidth ?? context.show3Width) - 5.w) * 0.3,
                                ),
                                child: UiText.text(
                                  subTitleUnit,
                                  subTitleFontColor ?? context.colorScheme.onPrimary,
                                  titleFontSize ?? 12.sp,
                                  fontWeight: subTitleFontWeight ?? FontWeight.w500,
                                  textAlign: subTitleTextAlign ?? TextAlign.center,
                                ),
                              ),
                            ],
                          ],
                        )
                      : PriceText(
                          pairId,
                          pairSubTitle,
                          priceMode: pairSubTitleMode,
                          fontSize: subTitleFontSize ?? 12.sp,
                          fontWeight: subTitleFontWeight ?? FontWeight.w500,
                          width: subTitleWidth,
                          textAlign: subTitleTextAlign,
                          needDollarSymbol: subTitleNeedDollarSymbol,
                          color: subTitleFontColor,
                        ),
                ],
                if (subTitle != null) ...[
                  UiSizeBox.gapVertical(6.w),
                  SizedBox(
                    width: subTitleWidth,
                    child: SizedBox(
                      height: 16.w,
                      child: Align(
                        alignment:
                            mainAxisAlignment == MainAxisAlignment.start ? Alignment.centerLeft : Alignment.centerRight,
                        child: UiText.text(
                          subTitle,
                          subTitleFontColor ??
                              (subTitle.startsWith("-")
                                  ? ColorName.red
                                  : subTitle.startsWith("+")
                                      ? context.colorScheme.primary
                                      : context.colorScheme.onSecondary),
                          subTitleFontSize ?? 10.sp,
                          fontWeight: subTitleFontWeight ?? FontWeight.w500,
                          textAlign: subTitleTextAlign ?? TextAlign.center,
                        ),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }

  static Widget layerPairOfDataCell(
    BuildContext context, {
    String? pairId,
    String? logo,
    String? title,
    String? subTitle,
    String? leverage,
  }) {
    return SizedBox(
      height: 60.w,
      width: double.infinity,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          if (logo != null) ...[
            logo.toImage(
              width: 24.w,
              height: 24.w,
              borderRadius: 12.w,
              placeholderTitle: title,
            ),
            UiSizeBox.gapHorizontal(6.w),
          ],
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                height: 20.w,
                child: UiText.text(
                  title ?? "",
                  context.colorScheme.onPrimary,
                  12.sp,
                  fontWeight: FontWeight.w600,
                  textAlign: TextAlign.start,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  if (leverage != null) ...[
                    Container(
                      height: 12.w,
                      padding: EdgeInsets.symmetric(horizontal: 2.w),
                      decoration: BoxDecoration(
                        color: context.colorScheme.secondary,
                        borderRadius: BorderRadius.circular(2.w),
                      ),
                      child: Center(
                        child: UiText.text(
                          leverage,
                          context.colorScheme.primary,
                          10.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    UiSizeBox.gapHorizontal(6.w),
                  ],
                  if (subTitle != null) ...[
                    SizedBox(
                      height: 16.w,
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: pairId != null
                            ? PriceText(
                                pairId,
                                subTitle,
                                priceMode: PriceMode.price,
                                color: context.colorScheme.onSecondary,
                                fontSize: 10.sp,
                                fontWeight: FontWeight.w500,
                                needDollarSymbol: true,
                              )
                            : UiText.text(
                                subTitle,
                                context.colorScheme.onSecondary,
                                10.sp,
                                fontWeight: FontWeight.w500,
                              ),
                      ),
                    ),
                  ]
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  static Widget layerPair24hChangeOfDataCell(BuildContext context, String title) {
    return SizedBox(
      height: 60.w,
      width: double.infinity,
      child: Align(
        alignment: Alignment.centerRight,
        child: Container(
          width: 72.w,
          height: 26.w,
          decoration: BoxDecoration(
            color: title.startsWith("-")
                ? CandlestickStyleType.classic.downColor
                : title.startsWith("+")
                    ? CandlestickStyleType.classic.upColor
                    : context.colorScheme.error,
            borderRadius: BorderRadius.circular(8.w),
          ),
          child: Center(
            child: UiText.text(
              title,
              ColorName.white, // 这个是白色不要动
              12.sp,
              fontWeight: FontWeight.w600,
              textAlign: TextAlign.start,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ),
      ),
    );
  }

  static Widget layerPairLogoOfDataCell(
    BuildContext context, {
    String? logo,
    String? coinName,
    double? titleWidth,
    double? height,
    MainAxisAlignment? mainAxisAlignment,
    required OrderWay orderWay,
  }) {
    return SizedBox(
      width: double.infinity,
      height: height ?? 60.w,
      child: Row(
        mainAxisAlignment: mainAxisAlignment ?? MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (logo != null) ...[
            logo.toImage(
              width: 24.w,
              height: 24.w,
              borderRadius: 12.w,
            ),
            UiSizeBox.gapHorizontal(4.w),
          ],
          if (coinName != null)
            ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: (titleWidth ?? context.show3Width) -
                    5.w -
                    (logo != null ? 28.w : 0) -
                    (OrderWayUtils.isLong(orderWay) || OrderWayUtils.isShort(orderWay) ? 20.w : 0),
              ),
              child: UiText.text(
                coinName,
                context.colorScheme.onPrimary,
                12.sp,
                fontWeight: FontWeight.w600,
                textAlign: TextAlign.start,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          // 2、长 4 跌
          if (OrderWayUtils.isLong(orderWay)) ...[
            UiSizeBox.gapHorizontal(4.w),
            Assets.images_icons_ic_chevrons_up.svg(
              fit: BoxFit.contain,
              width: 16.w,
            ),
          ],
          if (OrderWayUtils.isShort(orderWay)) ...[
            UiSizeBox.gapHorizontal(4.w),
            Assets.images_icons_ic_chevrons_down.svg(
              fit: BoxFit.contain,
              width: 16.w,
            ),
          ],
        ],
      ),
    );
  }
}
