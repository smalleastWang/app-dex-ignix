import 'package:iginx/core/di/injection_locator.dart';
import 'package:iginx/core/network/socket/websocket_manager.dart';
import 'package:iginx/data/shared/repositories/link_desktop_wallet_repository_impl.dart';
import 'package:iginx/data/shared/repositories/websocket_repository_impl.dart';
import 'package:iginx/domain/shared/repositories/link_desktop_wallet_repository.dart';
import 'package:iginx/domain/shared/repositories/websocket_repository.dart';
import 'package:iginx/domain/shared/usecase/connect_websocket_use_case.dart';
import 'package:iginx/domain/shared/usecase/disconnect_websocket_use_case.dart';
import 'package:iginx/domain/shared/usecase/get_websocket_data_stream_use_case.dart';
import 'package:iginx/domain/shared/usecase/get_websocket_state_stream_use_case.dart';
import 'package:iginx/domain/shared/usecase/network_latency_checker_use_case.dart';
import 'package:iginx/domain/shared/usecase/refresh_websocket_user_token_use_case.dart';
import 'package:iginx/domain/shared/usecase/subscribe_ticker_cancel_other_ticker_use_case.dart';
import 'package:iginx/domain/shared/usecase/subscribe_ticker_no_cancel_other_ticker_use_case.dart';
import 'package:iginx/domain/shared/usecase/subscribe_topic_use_case.dart';
import 'package:iginx/domain/shared/usecase/unsubscribe_topic_use_case.dart';
import 'package:iginx/domain/user/usecase/get_user_token_use_case.dart';

class WebSocketInjection {
  static Future<void> configureWebSocketLayerInjection() async {
    getIt.registerSingleton<WebsocketManager>(
      WebsocketManager(
        userToken: await getIt<GetUserTokenUseCase>().call(params: null),
        networkLatencyCheckerUseCase: getIt<NetworkLatencyCheckerUseCase>(),
      ),
    );
    getIt.registerSingleton<WebSocketRepository>(
      WebSocketRepositoryImpl(manager: getIt<WebsocketManager>()),
    );
    getIt.registerSingleton<ConnectWebSocketUseCase>(
      ConnectWebSocketUseCase(getIt<WebSocketRepository>()),
    );
    getIt.registerSingleton<DisconnectWebSocketUseCase>(
      DisconnectWebSocketUseCase(getIt<WebSocketRepository>()),
    );
    getIt.registerSingleton<SubscribeTopicUseCase>(
      SubscribeTopicUseCase(getIt<WebSocketRepository>()),
    );
    getIt.registerSingleton<UnsubscribeTopicUseCase>(
      UnsubscribeTopicUseCase(getIt<WebSocketRepository>()),
    );
    getIt.registerSingleton<SubscribeTickerCancelOtherTickerUseCase>(
      SubscribeTickerCancelOtherTickerUseCase(getIt<WebSocketRepository>()),
    );
    getIt.registerSingleton<SubscribeTickerNoCancelOtherTickerUseCase>(
      SubscribeTickerNoCancelOtherTickerUseCase(getIt<WebSocketRepository>()),
    );
    getIt.registerSingleton<RefreshWebsocketUserTokenUseCase>(
      RefreshWebsocketUserTokenUseCase(getIt<WebSocketRepository>()),
    );
    getIt.registerSingleton<GetWebsocketDataStreamUseCase>(
      GetWebsocketDataStreamUseCase(getIt<WebSocketRepository>()),
    );

    getIt.registerSingleton<GetWebsocketStateStreamUseCase>(
      GetWebsocketStateStreamUseCase(getIt<WebSocketRepository>()),
    );

    /// link desktop wallet
    getIt.registerFactoryParam<LinkDesktopWalletRepository, String, void>(
      (param1, param2) => LinkDesktopWalletRepositoryImpl(
        manager: WebsocketManager(
          isLinkDesktopWallet: true,
          apiKey: param1,
          networkLatencyCheckerUseCase: getIt<NetworkLatencyCheckerUseCase>(),
        ),
      ),
    );
  }
}
