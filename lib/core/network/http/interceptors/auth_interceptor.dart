import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:ignix/core/env.dart';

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
    options.headers.putIfAbsent('App-Id', () => Env.appId);
    options.headers.putIfAbsent('X-Device-Type', () => Env.deviceType);
    if (token.isNotEmpty) {
      options.headers.putIfAbsent('Authorization', () => 'Bearer $token');
    }

    super.onRequest(options, handler);
  }
}
