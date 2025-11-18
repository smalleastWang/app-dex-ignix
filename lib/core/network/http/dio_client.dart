import 'package:ignix/core/network/http/dio_configs.dart';
import 'package:dio/dio.dart';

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
}
