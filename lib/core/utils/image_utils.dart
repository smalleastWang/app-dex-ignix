import 'package:ignix/ui/common/shared/ui_text.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:http/http.dart' as http;

class CustomHttpFileService extends HttpFileService {
  final http.Client _httpClient;
  final Duration _timeout;

  CustomHttpFileService({http.Client? httpClient, Duration? timeout})
      : _httpClient = httpClient ?? http.Client(),
        _timeout = timeout ?? Duration(seconds: 5);

  @override
  Future<FileServiceResponse> get(String url, {Map<String, String>? headers}) async {
    final req = http.Request('GET', Uri.parse(url));
    if (headers != null) {
      req.headers.addAll(headers);
    }
    final httpResponse = await _httpClient.send(req).timeout(_timeout);

    return HttpGetResponse(httpResponse);
  }
}

class CustomCacheManager extends CacheManager {
  static const key = 'customCacheKey';

  CustomCacheManager()
      : super(
          Config(
            key,
            fileService: CustomHttpFileService(httpClient: http.Client()),
          ),
        );
}

class ImageUtils {
  static final CustomCacheManager _cacheManager = CustomCacheManager();

  static final Color defaultPlaceholderColor = Colors.transparent;
  static final Color defaultErrorColor = Colors.transparent;

  static Future<void> clearCache() async {
    return await _cacheManager.emptyCache();
  }

  static Future<void> removeFromCache(String url) async {
    return await _cacheManager.removeFile(url);
  }

  static Future<bool> isImageCached(String url) async {
    return url.isNotEmpty && await _cacheManager.getFileFromCache(url) != null;
  }

  static Widget createCachedImage({
    required String url,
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
    if (url.isEmpty) {
      return _buildErrorWidget(
        placeholderTitle: placeholderTitle,
        width: width,
        height: height,
        borderRadius: borderRadius,
        errorColor: errorColor,
        customErrorWidget: errorWidget,
      );
    }

    Widget image = CachedNetworkImage(
      imageUrl: url,
      width: width,
      height: height,
      fit: fit,
      color: color,
      colorBlendMode: colorBlendMode,
      placeholder: (context, url) {
        return placeholderWidget ??
            _buildPlaceholder(
              width: width,
              height: height,
              progress: -1,
              placeholderColor: placeholderColor,
            );
      },
      errorWidget: (context, url, error) {
        return errorWidget ??
            _buildErrorWidget(
              placeholderTitle: placeholderTitle,
              width: width,
              height: height,
              borderRadius: borderRadius,
              errorColor: errorColor,
              customErrorWidget: errorWidget,
            );
      },
      progressIndicatorBuilder: onProgress != null
          ? (context, url, downloadProgress) {
              onProgress.call(downloadProgress.progress ?? 0);
              return _buildPlaceholder(
                width: width,
                height: height,
                progress: downloadProgress.progress ?? 0,
                placeholderColor: placeholderColor,
              );
            }
          : null,
      fadeInDuration: fadeInDuration ?? const Duration(milliseconds: 300),
      fadeOutDuration: fadeOutDuration ?? const Duration(milliseconds: 300),
      cacheManager: _cacheManager,
      cacheKey: cacheKey,
      memCacheWidth: memoryCacheWidth,
      memCacheHeight: memoryCacheHeight,
      maxWidthDiskCache: maxWidthDiskCache,
      maxHeightDiskCache: maxHeightDiskCache,
    );

    if (isCircle) {
      return ClipOval(child: image);
    } else if (borderRadius > 0) {
      return ClipRRect(borderRadius: BorderRadius.circular(borderRadius), child: image);
    }

    return image;
  }

  static Widget _buildPlaceholder({
    double? width,
    double? height,
    double? progress,
    Color? placeholderColor,
  }) {
    return Container(
      width: width,
      height: height,
      color: placeholderColor ?? defaultPlaceholderColor,
      child: Center(
        child: CircularProgressIndicator(value: progress == -1 ? null : progress, strokeWidth: 1.w),
      ),
    );
  }

  static Widget _buildErrorWidget({
    String? placeholderTitle,
    double? width,
    double? height,
    double borderRadius = 0,
    Color? errorColor,
    Widget? customErrorWidget,
  }) {
    if (customErrorWidget != null) return customErrorWidget;

    double size = width ?? 0;
    if (width == height) {
      size = width ?? 0;
    } else {
      size = (width ?? 0) > (height ?? 0) ? (width ?? 0) : (height ?? 0);
    }

    String? val = placeholderTitle != null && placeholderTitle.isNotEmpty ? placeholderTitle.substring(0, 1) : null;

    Widget widget = Container(
      width: width,
      height: height,
      color: errorColor ?? defaultErrorColor,
      child: Center(
        child: val != null
            ? UiText.text(
                val,
                Colors.grey,
                18.sp,
              )
            : Icon(
                Icons.broken_image_outlined,
                color: Colors.grey,
                size: size,
              ),
      ),
    );

    if (borderRadius > 0) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(borderRadius),
        child: widget,
      );
    } else {
      return widget;
    }
  }
}
