import 'package:iginx/core/constants.dart';
import 'package:iginx/core/local_storage/preference_helper.dart';
import 'package:iginx/core/network/network_constants.dart';
import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

class NetworkPermission {
  Future<PreferenceHelper> _init() async {
    return PreferenceHelper(
      await SharedPreferences.getInstance(),
      FlutterSecureStorage(aOptions: const AndroidOptions(encryptedSharedPreferences: true)),
    );
  }

  Future<void> request() async {
    PreferenceHelper helper = await _init();
    bool hasNetworkPermission = await helper.getBool(PreferenceKeys.hasNetworkPermission) ?? false;
    return hasNetworkPermission ? null : await reqNetworkPermission();
  }

  Future<void> reqNetworkPermission({int retryCount = 5}) async {
    if (retryCount == 0) {
      return;
    }
    try {
      await Dio().get(NetworkConstants.httpBaseUrl);
      PreferenceHelper helper = await _init();
      helper.set(PreferenceKeys.hasNetworkPermission, true);
      return;
    } on DioException catch (_) {
      await Future.delayed(Duration(seconds: 1));
      return await reqNetworkPermission(retryCount: retryCount - 1);
    }
  }
}
