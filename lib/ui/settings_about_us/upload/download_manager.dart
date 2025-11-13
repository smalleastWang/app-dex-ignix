import 'dart:io';
import 'dart:isolate';
import 'dart:ui';

import 'package:iginx/core/di/ui/build_context_service.dart';
import 'package:iginx/core/extensions/context_ext.dart';
import 'package:iginx/core/extensions/dynamic_ext.dart';
import 'package:iginx/domain/public/entities/public_app_info.dart';
import 'package:iginx/ui/settings_about_us/upload/update_error_dialog.dart';
import 'package:android_intent_plus/android_intent.dart';
import 'package:android_intent_plus/flag.dart';
import 'package:crypto/crypto.dart';
import 'package:flutter/material.dart';
import 'package:flutter_downloader/flutter_downloader.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:path_provider/path_provider.dart';
import 'package:url_launcher/url_launcher.dart';

import 'download_progress_dialog.dart';

@pragma('vm:entry-point')
class DownloadManager {
  static final ValueNotifier<double> _progressNotifier = ValueNotifier<double>(0.0);
  static final ValueNotifier<String> _statusNotifier = ValueNotifier<String>('准备下载...');
  static PublicAppInfo? _versionInfo;

  static bool get _isAndroid => _versionInfo?.platform == 1;

  static bool get _isIOS => _versionInfo?.platform == 2;

  static bool get _isForceUpdate => _versionInfo?.isForce == 1;

  static String _getCachedFileName() {
    return "update_${_versionInfo?.versionName ?? "error"}.apk";
  }

  static Future<String?> _getCachedPath() async {
    try {
      final directory = await getExternalStorageDirectory();
      if (directory == null) return null;

      final downloadDir = Directory('${directory.path}/apk');
      if (!await downloadDir.exists()) {
        await downloadDir.create(recursive: true);
      }

      return downloadDir.path;
    } catch (e) {
      // 忽略错误
    }
    return null;
  }

  static Future<File?> _getCachedApk() async {
    final path = await _getCachedPath();
    if (path == null) return null;
    final fileName = _getCachedFileName();

    final file = File('$path/$fileName');
    if (await file.exists()) {
      return file;
    }
    return null;
  }

  static Future<File?> _getCachedFile() async {
    try {
      final file = await _getCachedApk();
      if (file != null) {
        // _statusNotifier.value = '正在验证缓存文件...';
        final fileBytes = await file.readAsBytes();
        final md5Hash = md5.convert(fileBytes).toString();
        if (md5Hash == _versionInfo?.apkFileMd5) {
          return file;
        } else {
          await file.delete();
        }
      }
    } catch (e) {
      // 忽略错误
    }
    return null;
  }

  // 计算文件的MD5值
  static Future<String> _calculateMD5(File file) async {
    final fileBytes = await file.readAsBytes();
    return md5.convert(fileBytes).toString();
  }

  static Future<void> _verifyApk() async {
    try {
      // 获取apk
      File? apkFile = await _getCachedApk();
      if (apkFile == null) return;

      BuildContext? context = BuildContextService.navigatorKey.currentContext;
      if (context == null || !context.mounted) return;
      // 验证MD5
      _statusNotifier.value = context.text.version_upgrading_please_wait; // '正在验证文件...';
      final md5Hash = await _calculateMD5(apkFile);

      if (!context.mounted) return;
      if (md5Hash != _versionInfo?.apkFileMd5) {
        _statusNotifier.value = context.text.version_upgrading_please_wait; // '文件校验失败';
        await apkFile.delete();

        if (_isForceUpdate) _closeAllDialogs();
        _showErrorDialog(); //'文件校验失败，请重新下载');
        return;
      }

      // 安装APK
      _statusNotifier.value = context.text.version_upgrading_please_wait; // '准备安装...';
      await Future.delayed(const Duration(milliseconds: 100));
      _closeAllDialogs();

      await _installApk(apkFile);
    } catch (e) {
      // 忽略错误
    }
  }

  static Future<void> _installApk(File apkFile) async {
    try {
      final packageInfo = await PackageInfo.fromPlatform();
      final packageName = packageInfo.packageName;

// 生成 content uri
      final fileName = apkFile.path.split('/').last;
      final contentUri = 'content://$packageName.fileprovider/apk/$fileName';

      final intent = AndroidIntent(
        action: 'android.intent.action.VIEW',
        data: contentUri,
        type: 'application/vnd.android.package-archive',
        flags: <int>[
          Flag.FLAG_ACTIVITY_NEW_TASK,
          Flag.FLAG_GRANT_READ_URI_PERMISSION,
        ],
      );
      await intent.launch();
    } catch (e) {
      e.log();
      rethrow;
    }
  }

// 关闭所有对话框
  static void _closeAllDialogs() {
    try {
      if (BuildContextService.navigatorKey.currentContext != null) {
        Navigator.of(BuildContextService.navigatorKey.currentContext!).popUntil((route) => route.isFirst);
      }
    } catch (e) {
// 忽略错误
    }
  }

// 显示下载进度对话框
  static void _showProgressDialog({bool? isClose = false}) {
    BuildContext? context = BuildContextService.navigatorKey.currentContext;
    if (context != null && context.mounted) {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => ValueListenableBuilder<double>(
          valueListenable: _progressNotifier,
          builder: (context, progress, child) {
            return ValueListenableBuilder<String>(
              valueListenable: _statusNotifier,
              builder: (context, status, child) {
                return DownloadProgressDialog(
                  context: context,
                  progress: progress,
                  speedText: status,
                  isClose: isClose,
                );
              },
            );
          },
        ),
      );
    }
  }

// 显示错误对话框
  static void _showErrorDialog({String? message}) {
    BuildContext? context = BuildContextService.navigatorKey.currentContext;
    if (context != null && context.mounted) {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => UpdateErrorDialog(
          context: context,
          versionInfo: _versionInfo!,
          message: message,
          onCancel: _isForceUpdate ? null : () => Navigator.of(context).pop(),
          onUpdate: () async {
            Navigator.of(context).pop();
            downloadAndInstall(context, _versionInfo!, true);
          },
        ),
      );
    }
  }

  static Future<void> downloadAndInstall(BuildContext context, PublicAppInfo versionInfo, bool inApp) async {
    _versionInfo = versionInfo;

    if (_isIOS && versionInfo.iosAppStoreUrl != null) {
      Uri uri = Uri.parse(versionInfo.iosAppStoreUrl!.trim());
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      } else {
        _showErrorDialog(message: '无法打开 App Store');
      }
      return;
    }

    if (_isAndroid && Platform.isAndroid) {
      if (!inApp && versionInfo.downloadApkFileUrl != null) {
        Uri uri = Uri.parse(versionInfo.downloadApkFileUrl!.trim());
        if (await canLaunchUrl(uri)) {
          await launchUrl(uri, mode: LaunchMode.externalApplication);
        } else {
          _showErrorDialog(message: '无法打开 App Store');
        }
        return;
      }
      else {
        await inAppDownloadAndInstallOfAndroid(context, versionInfo);
      }

    }
  }

  static Future<void> inAppDownloadAndInstallOfAndroid(BuildContext context, PublicAppInfo versionInfo) async {
    try {
      // 重置进度和状态
      if (!context.mounted) return;
      _progressNotifier.value = 0.0;
      _statusNotifier.value = context.text.version_upgrading_please_wait; // '准备下载...';

      _showProgressDialog(isClose: !_isForceUpdate);

      // 检查缓存文件
      final cachedFile = await _getCachedFile();
      if (cachedFile != null) {
        if (!context.mounted) return;
        _progressNotifier.value = 1.0;
        _statusNotifier.value = context.text.version_upgrading_please_wait; // '准备安装...';
        await Future.delayed(const Duration(milliseconds: 100));
        _closeAllDialogs();
        await _installApk(cachedFile);
        return;
      }

      // 下载文件
      if (!context.mounted) return;
      _statusNotifier.value = context.text.version_downloading; // '正在下载...';

      downloadAndInstallOfAndroid(versionInfo);
    } catch (e) {
      e.log();
      _closeAllDialogs();
      _showErrorDialog(message: '更新包下载失败：$e');
    }
  }

  static Future<void> downloadAndInstallOfAndroid(PublicAppInfo versionInfo) async {
    await FlutterDownloader.initialize(debug: true, ignoreSsl: true);
    initDownloadListener();
    String saveDir = await _getCachedPath() ?? "";
    String fileName = _getCachedFileName();

    await FlutterDownloader.enqueue(
      url: versionInfo.downloadApkFileUrl ?? "",
      savedDir: saveDir,
      fileName: fileName,
      showNotification: true,
      openFileFromNotification: false,
    );
  }

  @pragma('vm:entry-point')
  static void downloadCallback(String id, int status, int progress) {
    final SendPort? send = IsolateNameServer.lookupPortByName('downloader_send_port');
    send?.send([id, status, progress]);
  }

  static void initDownloadListener() {
    ReceivePort port = ReceivePort();
    IsolateNameServer.registerPortWithName(port.sendPort, 'downloader_send_port');
    port.listen((dynamic data) {
      DownloadTaskStatus status = DownloadTaskStatus.fromInt(data[1]);
      int progress = data[2];
      _progressNotifier.value = (double.tryParse("$progress") ?? 0) * 0.01;
      if (DownloadTaskStatus.complete == status) {
        _verifyApk();
      }
      if (DownloadTaskStatus.running != status) {
        IsolateNameServer.removePortNameMapping('downloader_send_port');
      }
    });
    FlutterDownloader.registerCallback(downloadCallback);
  }
}
