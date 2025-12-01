import 'package:ignix/core/network/http/dio_configs.dart';
import 'package:dio/dio.dart';
import 'dart:io';
import 'package:dio/io.dart';
import 'package:flutter/foundation.dart';

class DioClient {
  final DioConfigs dioConfigs;
  final Dio _dio;

  DioClient({required this.dioConfigs})
      : _dio = Dio()
          ..options.baseUrl = dioConfigs.baseUrl
          ..options.connectTimeout = Duration(milliseconds: dioConfigs.connectionTimeout)
          ..options.receiveTimeout = Duration(milliseconds: dioConfigs.receiveTimeout)
          ..options.responseType = ResponseType.plain
          ..options.contentType = Headers.jsonContentType {
    // if (kDebugMode) {
    //   final adapter = _dio.httpClientAdapter as IOHttpClientAdapter;
    //   adapter.createHttpClient = () {
    //     final client = HttpClient();
    //     client.findProxy = (uri) => 'PROXY 127.0.0.1:9090';
    //     client.badCertificateCallback = (cert, host, port) => true;
    //     return client;
    //   };
    // }
  }

  Dio get dio => _dio;

  Dio addInterceptors(Iterable<Interceptor> interceptors) {
    return _dio..interceptors.addAll(interceptors);
  }

  Future<bool> uploadBaseUrl(String baseUrl) async {
    dio.options.baseUrl = baseUrl;
    return true;
  }
}
