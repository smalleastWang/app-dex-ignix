import 'dart:async';

import 'package:ignix/core/di/injection_locator.dart';
import 'package:ignix/core/env.dart';
import 'package:ignix/core/network/http/dio_client.dart';
import 'package:ignix/core/network/http/dio_configs.dart';
import 'package:ignix/core/network/http/interceptors/auth_interceptor.dart';
import 'package:ignix/core/network/http/interceptors/curl_logger_interceptor.dart';
import 'package:ignix/core/network/http/interceptors/login_state_checker_interceptor.dart';
import 'package:ignix/core/network/http/interceptors/network_latency_interceptor.dart';
import 'package:ignix/core/network/http/interceptors/auto_network_switch_interceptor.dart';
import 'package:ignix/core/network/http/interceptors/surf_request_header_interceptor.dart';
import 'package:ignix/core/network/network_constants.dart';
import 'package:ignix/core/wrapper/surf_talker_wrapper.dart';
import 'package:ignix/data/market/sources/market_api_service.dart';
import 'package:ignix/data/pool/sources/pool_api_service.dart';
import 'package:ignix/data/public/sources/public_api_service.dart';
import 'package:ignix/data/shared/sources/config_api_service.dart';
import 'package:ignix/data/transfer/sources/transfer_api_service.dart';
import 'package:ignix/data/user/sources/user_api_service.dart';
import 'package:ignix/domain/user/usecase/get_user_token_use_case.dart';
import 'package:flutter/foundation.dart';
import 'package:privy_flutter/privy_flutter.dart';

class RemoteModule {
  static Future<void> configureRemoteModuleInjection() async {
    final dioClient = DioClient(
      dioConfigs: DioConfigs(
        baseUrl: NetworkConstants.httpBaseUrl,
        connectionTimeout: NetworkConstants.httpConnectionTimeout,
        receiveTimeout: NetworkConstants.httpReceiveTimeout,
      ),
    )
      ..addInterceptors(
        [
          AuthInterceptor(
            accessToken: () async => await getIt<GetUserTokenUseCase>().call(params: null),
          ),
          SurfRequestHeaderInterceptor(),
          LoginStateCheckerInterceptor(),
          CurlLoggerInterceptor(printOnSuccess: true),
          SurfTalkerWrapper.talkerDioLogger,
          NetworkLatencyInterceptor(),
          AutoNetworkSwitchInterceptor(),
        ],
      );

    await dioClient.initDebugProxyIfNeeded();

    getIt.registerSingleton<DioClient>(dioClient);

    getIt.registerSingleton<Privy>(
      Privy.init(
        config: PrivyConfig(
          appId: Env.privyIoAppId,
          appClientId: Env.privyIoClientId,
          logLevel: kDebugMode ? PrivyLogLevel.verbose : PrivyLogLevel.none,
        ),
      ),
    );

    getIt.registerSingleton<UserApiService>(UserApiService(getIt<DioClient>().dio));

    getIt.registerSingleton<PublicApiService>(PublicApiService(getIt<DioClient>().dio));

    getIt.registerSingleton<PoolApiService>(PoolApiService(getIt<DioClient>().dio));

    getIt.registerSingleton<TransferApiService>(TransferApiService(getIt<DioClient>().dio));

    getIt.registerSingleton<ConfigApiService>(ConfigApiService(getIt<DioClient>().dio));

    getIt.registerSingleton<MarketApiService>(MarketApiService(getIt<DioClient>().dio));
  }
}
