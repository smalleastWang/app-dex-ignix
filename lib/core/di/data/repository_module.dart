import 'dart:async';

import 'package:iginx/core/di/injection_locator.dart';
import 'package:iginx/core/local_storage/preference_helper.dart';
import 'package:iginx/data/market/repositories/market_repository_impl.dart';
import 'package:iginx/data/market/sources/market_api_service.dart';
import 'package:iginx/data/pool/repositories/pool_repository_impl.dart';
import 'package:iginx/data/pool/sources/pool_api_service.dart';
import 'package:iginx/data/public/repositories/public_repository_impl.dart';
import 'package:iginx/data/public/sources/public_api_service.dart';
import 'package:iginx/data/settings/repositories/settings_repository_impl.dart';
import 'package:iginx/data/shared/repositories/config_repository_impl.dart';
import 'package:iginx/data/shared/sources/config_api_service.dart';
import 'package:iginx/data/transfer/repositories/transfer_repository_impl.dart';
import 'package:iginx/data/transfer/sources/transfer_api_service.dart';
import 'package:iginx/data/user/repositories/user_repository_impl.dart';
import 'package:iginx/data/user/sources/user_api_service.dart';
import 'package:iginx/domain/market/repositories/market_repository.dart';
import 'package:iginx/domain/pool/repositories/pool_repository.dart';
import 'package:iginx/domain/public/repositories/public_repository.dart';
import 'package:iginx/domain/settings/repositories/settings_repository.dart';
import 'package:iginx/domain/shared/repositories/config_repository.dart';
import 'package:iginx/domain/transfer/repositories/transfer_repository.dart';
import 'package:iginx/domain/user/repositories/user_repository.dart';

class RepositoryModule {
  static Future<void> configureRepositoryModuleInjection() async {
    getIt.registerSingleton<UserRepository>(
      UserRepositoryImpl(
        helper: getIt<PreferenceHelper>(),
        apiService: getIt<UserApiService>(),
      ),
    );

    getIt.registerSingleton<PublicRepository>(
      PublicRepositoryImpl(
        helper: getIt<PreferenceHelper>(),
        apiService: getIt<PublicApiService>(),
      ),
    );

    getIt.registerSingleton<PoolRepository>(
      PoolRepositoryImpl(
        helper: getIt<PreferenceHelper>(),
        apiService: getIt<PoolApiService>(),
      ),
    );

    getIt.registerSingleton<SettingsRepository>(
      SettingsRepositoryImpl(
        helper: getIt<PreferenceHelper>(),
      ),
    );

    getIt.registerSingleton<TransferRepository>(
      TransferRepositoryImpl(
        helper: getIt<PreferenceHelper>(),
        apiService: getIt<TransferApiService>(),
      ),
    );

    getIt.registerSingleton<ConfigRepository>(ConfigRepositoryImpl(apiService: getIt<ConfigApiService>()));

    getIt.registerSingleton<MarketRepository>(MarketRepositoryImpl(apiService: getIt<MarketApiService>()));
  }
}
