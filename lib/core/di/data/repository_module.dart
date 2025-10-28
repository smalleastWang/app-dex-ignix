import 'dart:async';

import 'package:Surf/core/di/injection_locator.dart';
import 'package:Surf/core/local_storage/preference_helper.dart';
import 'package:Surf/data/market/repositories/market_repository_impl.dart';
import 'package:Surf/data/market/sources/market_api_service.dart';
import 'package:Surf/data/pool/repositories/pool_repository_impl.dart';
import 'package:Surf/data/pool/sources/pool_api_service.dart';
import 'package:Surf/data/public/repositories/public_repository_impl.dart';
import 'package:Surf/data/public/sources/public_api_service.dart';
import 'package:Surf/data/settings/repositories/settings_repository_impl.dart';
import 'package:Surf/data/shared/repositories/config_repository_impl.dart';
import 'package:Surf/data/shared/sources/config_api_service.dart';
import 'package:Surf/data/transfer/repositories/transfer_repository_impl.dart';
import 'package:Surf/data/transfer/sources/transfer_api_service.dart';
import 'package:Surf/data/user/repositories/user_repository_impl.dart';
import 'package:Surf/data/user/sources/user_api_service.dart';
import 'package:Surf/domain/market/repositories/market_repository.dart';
import 'package:Surf/domain/pool/repositories/pool_repository.dart';
import 'package:Surf/domain/public/repositories/public_repository.dart';
import 'package:Surf/domain/settings/repositories/settings_repository.dart';
import 'package:Surf/domain/shared/repositories/config_repository.dart';
import 'package:Surf/domain/transfer/repositories/transfer_repository.dart';
import 'package:Surf/domain/user/repositories/user_repository.dart';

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
