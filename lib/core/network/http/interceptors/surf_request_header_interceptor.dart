import 'package:iginx/core/env.dart';
import 'package:iginx/core/utils/request_headers_utils.dart';
import 'package:dio/dio.dart';

class SurfRequestHeaderInterceptor extends Interceptor {
  SurfRequestHeaderInterceptor();

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    (await RequestHeadersUtils.getRequestHeaders()).forEach((key, value) => options.headers[key] = value);

    if (Env.isProd || Env.isV2) {
      options.headers['Uac'] = DateTime.now().millisecondsSinceEpoch.toString();
    }

    super.onRequest(options, handler);
  }
}
