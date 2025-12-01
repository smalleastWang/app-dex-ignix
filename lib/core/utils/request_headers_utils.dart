import 'dart:io';

import 'package:ignix/core/di/injection_locator.dart';
import 'package:ignix/core/env.dart';
import 'package:ignix/domain/settings/usecase/get_language_use_case.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:package_info_plus/package_info_plus.dart';

class RequestHeadersUtils {
  RequestHeadersUtils._();

  static final deviceInfoPlugin = DeviceInfoPlugin();

  static Future<Map<String, String>> getRequestHeaders() async {
    return {
      'User-Agent': (await getUserAgent()).toString(),
      'App-Version-Name': (await getVersionName()).toString(),
      'App-Version-Code': (await getVersionCode()).toString(),
      'Device-Model': (await getDeviceModel()).toString(),
      'Platform': (await getPlatform()).toString(),
      'platform-type': (await getPlatform()).toString() == "iOS" ? "2" : "1",
      'System-Version': (await getSystemVersion()).toString(),
      "Lang": (await getLanguage()).toString(),
    };
  }

  static Future<String> getUserAgent() async {
    return Env.deviceType;
  }

  static Future<String> getVersionName() async {
    return (await PackageInfo.fromPlatform()).version;
  }

  static Future<String> getVersionCode() async {
    return (await PackageInfo.fromPlatform()).buildNumber;
  }

  static Future<String> getDeviceName() async {
    if (Platform.isAndroid) {
      return (await deviceInfoPlugin.androidInfo).name;
    } else if (Platform.isIOS) {
      return (await deviceInfoPlugin.iosInfo).name;
    } else {
      return "Unknown";
    }
  }

  static Future<String> getDeviceModel() async {
    if (Platform.isAndroid) {
      return (await deviceInfoPlugin.androidInfo).model;
    } else if (Platform.isIOS) {
      return (await deviceInfoPlugin.iosInfo).model;
    } else {
      return "Unknown";
    }
  }

  static Future<String> getPlatform() async {
    if (Platform.isAndroid) {
      return "Android";
    } else if (Platform.isIOS) {
      return "iOS";
    } else {
      return "Unknown";
    }
  }

  static Future<String> getSystemVersion() async {
    if (Platform.isAndroid) {
      return (await deviceInfoPlugin.androidInfo).version.release.toString();
    } else if (Platform.isIOS) {
      return (await deviceInfoPlugin.iosInfo).systemVersion;
    } else {
      return "Unknown";
    }
  }

  static Future<String> getLanguage() async {
    final languageCode = await getIt<GetLanguageCodeUseCase>().call(params: null);
    if (languageCode == "zh") {
      return "zh-cn"; // 特殊处理
    } else if (languageCode == "tl") {
      return "tl";
    } else {
      return "en";
    }
  }
}
