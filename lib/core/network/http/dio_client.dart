import 'package:flutter/foundation.dart';
import 'package:ignix/core/constants.dart';
import 'package:ignix/core/di/injection_locator.dart';
import 'package:ignix/core/env.dart';
import 'package:ignix/core/local_storage/preference_helper.dart';
import 'package:ignix/core/network/http/dio_configs.dart';
import 'package:dio/dio.dart';
import 'dart:io';
import 'package:dio/io.dart';

class DioClient {
  final DioConfigs dioConfigs;
  final Dio _dio;

  DioClient({required this.dioConfigs})
      : _dio = Dio()
          ..options.baseUrl = dioConfigs.baseUrl
          ..options.connectTimeout = Duration(milliseconds: dioConfigs.connectionTimeout)
          ..options.receiveTimeout = Duration(milliseconds: dioConfigs.receiveTimeout)
          ..options.responseType = ResponseType.plain
          ..options.contentType = Headers.jsonContentType;
  

  Dio get dio => _dio;

  Dio addInterceptors(Iterable<Interceptor> interceptors) {
    return _dio..interceptors.addAll(interceptors);
  }

  Future<bool> uploadBaseUrl(String baseUrl) async {
    dio.options.baseUrl = baseUrl;
    return true;
  }

  Future<void> initDebugProxyIfNeeded() async {
    final PreferenceHelper helper = getIt<PreferenceHelper>();
    final isUseProxy = await helper.getBool(PreferenceKeys.isUseProxy) ?? false;
    final proxyUrl = await helper.get(PreferenceKeys.proxyUrl) ?? '';
    if ((Env.isSit || kDebugMode) && isUseProxy && proxyUrl.isNotEmpty) {
      HttpOverrides.global = _DebugProxyHttpOverrides(proxyUrl);
      final adapter = _dio.httpClientAdapter as IOHttpClientAdapter;
      adapter.createHttpClient = () {
        final client = HttpClient();
        client.findProxy = (uri) => 'PROXY $proxyUrl';
        client.badCertificateCallback = (cert, host, port) => true;
        return client;
      };
    }
  }
}

class _DebugProxyHttpOverrides extends HttpOverrides {
  final String proxy;
  _DebugProxyHttpOverrides(this.proxy);
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    final client = super.createHttpClient(context);
    client.findProxy = (uri) => 'PROXY $proxy';
    client.badCertificateCallback = (cert, host, port) => true;
    return client;
  }
}
