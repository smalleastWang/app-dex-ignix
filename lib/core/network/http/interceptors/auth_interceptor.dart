import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

class AuthInterceptor extends Interceptor {
  final AsyncValueGetter<String?> accessToken;

  AuthInterceptor({
    required this.accessToken,
  });

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler
  ) async {
    final String token = await accessToken() ?? '';
    options.headers.putIfAbsent('App-Id', () => 'IGNIX_10001');
    options.headers.putIfAbsent('X-Device-Type', () => 'surf_one_mobile_app_one_surf_app');
    if (token.isNotEmpty) {
      options.headers.putIfAbsent('Authorization', () => 'Bearer $token');
    }

    super.onRequest(options, handler);
  }
}
