import 'package:iginx/core/di/injection_locator.dart';
import 'package:iginx/core/extensions/dynamic_ext.dart';
import 'package:iginx/ui/common/bloc/network_latency/network_latency_bloc.dart';
import 'package:iginx/ui/common/bloc/network_latency/network_latency_event.dart';
import 'package:dio/dio.dart';

class NetworkLatencyInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    options.extra['startTime'] = DateTime.now();
    super.onRequest(options, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    _handleLatency(response.requestOptions);
    super.onResponse(response, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    _handleLatency(err.requestOptions);
    super.onError(err, handler);
  }

  void _handleLatency(RequestOptions options) {
    final startTime = options.extra['startTime'] as DateTime?;
    if (startTime != null) {
      final duration = DateTime.now().difference(startTime);

      'Api Execute Duration: ${duration.inMilliseconds}ms, path: ${options.uri}'.log();

      if (duration.inMilliseconds > 10_000) {
        getIt<NetworkLatencyBloc>().add(LatencyTooHigh(duration));
      }
    }
  }
}
