import 'package:ignix/core/di/injection_locator.dart';
import 'package:ignix/core/local_storage/preference_helper.dart';
import 'package:ignix/data/settings/repositories/settings_repository_impl.dart';
import 'package:ignix/domain/settings/usecase/get_network_line_use_case.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'http/dio_client.dart';

class NetworkConstants {
  NetworkConstants._();

  static String httpBaseUrl = '';

  static const int httpConnectionTimeout = 20_000;

  static const int httpReceiveTimeout = 20_000;

  static String wssBaseUrl = '';

  static const int wssReconnectDelay = 5000;

  static const int wssMaxReconnectAttempts = 5;

  static const bool wssEnableUnlimitedReconnect = true;

  static Future<String> uploadBsaeUrl({String? baseUrl}) async {
    if (baseUrl != null) {
      NetworkConstants.httpBaseUrl = "https://$baseUrl";
      NetworkConstants.wssBaseUrl = "wss://$baseUrl";
      getIt<DioClient>().uploadBaseUrl(NetworkConstants.httpBaseUrl);
      return NetworkConstants.httpBaseUrl;
    }

    PreferenceHelper helper = PreferenceHelper(
      await SharedPreferences.getInstance(),
      FlutterSecureStorage(aOptions: const AndroidOptions(encryptedSharedPreferences: true)),
    );

    String defBaseUrl = await GetNetworkLineUseCase(SettingsRepositoryImpl(helper: helper)).call(params: null);
    NetworkConstants.httpBaseUrl = "https://$defBaseUrl";
    NetworkConstants.wssBaseUrl = "wss://$defBaseUrl";
    return NetworkConstants.httpBaseUrl;
  }
}
