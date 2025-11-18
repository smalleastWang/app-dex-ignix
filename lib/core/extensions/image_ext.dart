import 'package:ignix/core/extensions/dynamic_ext.dart';
import 'package:ignix/core/utils/image_utils.dart';
import 'package:flutter/material.dart';
import 'package:talker/talker.dart';

extension ImageExt on String? {
  Widget toImage({
    double? width,
    double? height,
    BoxFit fit = BoxFit.cover,
    double borderRadius = 0,
    bool isCircle = false,
    Color? color,
    BlendMode? colorBlendMode,
    String? placeholderTitle,
    Color? placeholderColor,
    Widget? placeholderWidget,
    Color? errorColor,
    Widget? errorWidget,
    Duration? fadeInDuration,
    Duration? fadeOutDuration,
    String? cacheKey,
    int? memoryCacheWidth,
    int? memoryCacheHeight,
    int? maxWidthDiskCache,
    int? maxHeightDiskCache,
    Function(double progress)? onProgress,
    VoidCallback? onComplete,
  }) {
    if (this == null) {
      "toImage() is null".log(level: LogLevel.error);
      return SizedBox.shrink();
    }

    return ImageUtils.createCachedImage(
      url: this!,
      width: width,
      height: height,
      fit: fit,
      borderRadius: borderRadius,
      isCircle: isCircle,
      color: color,
      colorBlendMode: colorBlendMode,
      placeholderTitle: placeholderTitle,
      placeholderColor: placeholderColor,
      placeholderWidget: placeholderWidget,
      errorColor: errorColor,
      errorWidget: errorWidget,
      fadeInDuration: fadeInDuration,
      fadeOutDuration: fadeOutDuration,
      cacheKey: cacheKey,
      memoryCacheWidth: memoryCacheWidth,
      memoryCacheHeight: memoryCacheHeight,
      maxWidthDiskCache: maxWidthDiskCache,
      maxHeightDiskCache: maxHeightDiskCache,
      onProgress: onProgress,
      onComplete: onComplete,
    );
  }
}
