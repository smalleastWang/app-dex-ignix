import 'dart:async';

import 'package:iginx/core/di/injection_locator.dart';
import 'package:iginx/core/local_storage/preference_helper.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocalModule {
  static Future<void> configureLocalModuleInjection() async {
    getIt.registerSingleton<PreferenceHelper>(
      PreferenceHelper(
        await SharedPreferences.getInstance(),
        FlutterSecureStorage(aOptions: const AndroidOptions(encryptedSharedPreferences: true)),
      ),
    );
  }
}
