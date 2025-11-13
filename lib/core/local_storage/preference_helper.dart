import 'dart:io';

import 'package:iginx/core/env.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PreferenceHelper {
  final SharedPreferences _sharedPreference;
  final FlutterSecureStorage _flutterSecureStorage;

  PreferenceHelper(this._sharedPreference, this._flutterSecureStorage);

  Future<String?> get(String key) {
    if (Env.isEnableEncryption && !Platform.isIOS) {
      return _flutterSecureStorage.read(key: key);
    } else {
      return Future.value(_sharedPreference.getString(key));
    }
  }

  Future<bool?> getBool(String key) => get(key).then(((value) {
        return value != null ? bool.tryParse(value) : null;
      }));

  Future<int?> getInt(String key) => get(key).then(((value) {
        return value != null ? int.tryParse(value) : null;
      }));

  Future<void> set(String key, dynamic value) {
    if (Env.isEnableEncryption && !Platform.isIOS) {
      return _flutterSecureStorage.write(key: key, value: value.toString());
    } else {
      return _sharedPreference.setString(key, value.toString());
    }
  }

  Future<bool> containsKey(String key) {
    if (Env.isEnableEncryption && !Platform.isIOS) {
      return _flutterSecureStorage.containsKey(key: key);
    } else {
      return Future.value(_sharedPreference.containsKey(key));
    }
  }

  Future<void> delete(String key) {
    if (Env.isEnableEncryption && !Platform.isIOS) {
      return _flutterSecureStorage.delete(key: key);
    } else {
      return _sharedPreference.remove(key);
    }
  }

  Future<void> clear() {
    if (Env.isEnableEncryption && !Platform.isIOS) {
      return _flutterSecureStorage.deleteAll();
    } else {
      return _sharedPreference.clear();
    }
  }

  Future<void> reload() {
    return _sharedPreference.reload();
  }
}
