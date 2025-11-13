import 'dart:async';

import 'package:iginx/core/di/injection_locator.dart';
import 'package:iginx/core/env.dart';
import 'package:iginx/core/network/http/dio_client.dart';
import 'package:iginx/core/network/http/dio_configs.dart';
import 'package:iginx/core/network/http/interceptors/auth_interceptor.dart';
import 'package:iginx/core/network/http/interceptors/curl_logger_interceptor.dart';
import 'package:iginx/core/network/http/interceptors/login_state_checker_interceptor.dart';
import 'package:iginx/core/network/http/interceptors/network_latency_interceptor.dart';
import 'package:iginx/core/network/http/interceptors/auto_network_switch_interceptor.dart';
import 'package:iginx/core/network/http/interceptors/surf_request_header_interceptor.dart';
import 'package:iginx/core/network/network_constants.dart';
import 'package:iginx/core/wrapper/surf_talker_wrapper.dart';
import 'package:iginx/data/market/sources/market_api_service.dart';
import 'package:iginx/data/pool/sources/pool_api_service.dart';
import 'package:iginx/data/public/sources/public_api_service.dart';
import 'package:iginx/data/shared/sources/config_api_service.dart';
import 'package:iginx/data/transfer/sources/transfer_api_service.dart';
import 'package:iginx/data/user/sources/user_api_service.dart';
import 'package:iginx/domain/user/usecase/get_user_token_use_case.dart';
import 'package:flutter/foundation.dart';
import 'package:privy_flutter/privy_flutter.dart';

class RemoteModule {
  static Future<void> configureRemoteModuleInjection() async {
    getIt.registerSingleton<DioClient>(
      DioClient(
        dioConfigs: DioConfigs(
          baseUrl: NetworkConstants.httpBaseUrl,
          connectionTimeout: NetworkConstants.httpConnectionTimeout,
          receiveTimeout: NetworkConstants.httpReceiveTimeout,
        ),
      )..addInterceptors(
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
        ),
    );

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
