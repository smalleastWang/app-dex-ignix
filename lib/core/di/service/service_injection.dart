import 'package:ignix/core/di/injection_locator.dart';
import 'package:ignix/domain/pool/usecase/get_pair_list_use_case.dart';
import 'package:ignix/domain/pool/usecase/get_pool_pair_innovation_list_use_case.dart';
import 'package:ignix/domain/pool/usecase/get_pool_pair_favorite_list_use_case.dart';
import 'package:ignix/domain/pool/usecase/get_pool_pair_menu_list_use_case.dart';
import 'package:ignix/domain/pool/usecase/get_pool_pair_new_listing_list_use_case.dart';
import 'package:ignix/domain/public/usecase/get_trade_list_use_case.dart';
import 'package:ignix/domain/public/usecase/get_trading_config_use_case.dart';
import 'package:ignix/domain/shared/repositories/link_desktop_wallet_repository.dart';
import 'package:ignix/domain/shared/usecase/get_decimal_config_use_case.dart';
import 'package:ignix/domain/shared/usecase/get_websocket_data_stream_use_case.dart';
import 'package:ignix/domain/shared/usecase/get_websocket_state_stream_use_case.dart';
import 'package:ignix/domain/transfer/usecase/get_public_coin_list_use_case.dart';
import 'package:ignix/domain/user/usecase/get_open_order_use_case.dart';
import 'package:ignix/domain/user/usecase/get_position_use_case.dart';
import 'package:ignix/domain/user/usecase/get_user_assets_use_case.dart';
import 'package:ignix/service/account_cross_equity_service.dart';
import 'package:ignix/service/account_position_service.dart';
import 'package:ignix/service/account_trade_service.dart';
import 'package:ignix/service/coin_service.dart';
import 'package:ignix/service/decimal_config_service.dart';
import 'package:ignix/service/favorite_service.dart';
import 'package:ignix/service/global_service.dart';
import 'package:ignix/service/innovation_service.dart';
import 'package:ignix/service/link_desktop_wallet_service.dart';
import 'package:ignix/service/meme_service.dart';
import 'package:ignix/service/network_latency_monitor_service.dart';
import 'package:ignix/service/new_listing_service.dart';
import 'package:ignix/service/pair_service.dart';
import 'package:ignix/service/public_trade_service.dart';
import 'package:ignix/service/trade_fill_service.dart';
import 'package:ignix/service/trading_config_service.dart';
import 'package:ignix/service/user_assets_service.dart';
import 'package:ignix/service/websocket_dispatch_service.dart';
import 'package:ignix/ui/settings/bloc/account_bloc.dart';

class ServiceInjection {
  static Future<void> configureServiceLayerInjection() async {
    getIt.registerSingleton<WebsocketDispatchService>(
      WebsocketDispatchService(
        getIt<GetWebsocketDataStreamUseCase>(),
        getIt<GetWebsocketStateStreamUseCase>(),
      ),
    );

    getIt.registerSingleton<GlobalService>(GlobalService());

    getIt.registerSingleton<PairService>(
      PairService(getIt<GetPairListUseCase>(), getIt<GlobalService>()),
    );

    getIt.registerSingleton<MemeService>(
      MemeService(getIt<GetPoolPairMenuListUseCase>(), getIt<GlobalService>()),
    );

    getIt.registerSingleton<InnovationService>(
      InnovationService(getIt<GetPoolPairInnovationListUseCase>(), getIt<GlobalService>()),
    );

    getIt.registerSingleton<FavoriteService>(
      FavoriteService(getIt<GetPoolPairFavoriteListUseCase>(), getIt<GlobalService>(), getIt<PairService>()),
    );

    getIt.registerSingleton<NewListingsService>(
      NewListingsService(getIt<GetPoolPairNewListingListUseCase>(), getIt<GlobalService>()),
    );

    getIt.registerSingleton<PublicTradeService>(
      PublicTradeService(getIt<GetTradeListUseCase>(), getIt<GlobalService>()),
    );

    getIt.registerSingleton<UserAssetsService>(
      UserAssetsService(getIt<GetUserAssetsUseCase>(), getIt<WebsocketDispatchService>()),
    );

    getIt.registerSingleton<DecimalConfigService>(
      DecimalConfigService(getIt<GetDecimalConfigUseCase>(), getIt<GlobalService>()),
    );

    getIt.registerSingleton<AccountPositionService>(
      AccountPositionService(getIt<GetPositionUseCase>(), getIt<WebsocketDispatchService>()),
    );

    getIt.registerSingleton<CoinService>(
      CoinService(getIt<GetPublicCoinListUseCase>()),
    );

    getIt.registerFactoryParam<LinkDesktopWalletService, String, void>(
      (param1, param2) => LinkDesktopWalletService(getIt<LinkDesktopWalletRepository>(param1: param1)),
    );

    getIt.registerSingleton<AccountTradeService>(
      AccountTradeService(getIt<GetOpenOrderUseCase>(), getIt<WebsocketDispatchService>()),
    );

    getIt.registerSingleton<AccountCrossEquityService>(
      AccountCrossEquityService(getIt<WebsocketDispatchService>()),
    );

    getIt.registerSingleton<TradingConfigService>(
      TradingConfigService(getIt<GetTradingConfigUseCase>(), getIt<GlobalService>()),
    );

    getIt.registerSingleton<TradeFillService>(
      TradeFillService(getIt<WebsocketDispatchService>()),
    );

    getIt.registerSingleton<AccountBloc>(AccountBloc());

    getIt.registerSingleton<NetworkLatencyMonitorService>(NetworkLatencyMonitorService());
  }
}
