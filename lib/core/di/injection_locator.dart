import 'package:ignix/core/di/data/data_layer_injection.dart';
import 'package:ignix/core/di/service/service_injection.dart';
import 'package:ignix/core/di/ui/ui_layer_injection.dart';
import 'package:ignix/core/di/websocket/websocket_injection.dart';
import 'package:get_it/get_it.dart';

import 'domain/domain_layer_injection.dart';

final getIt = GetIt.instance;

class InjectionLocator {
  static Future<void> configureDependencies() async {
    await DataLayerInjection.configureDataLayerInjection();
    await DomainLayerInjection.configureDomainLayerInjection();
    await UiLayerInjection.configureUiLayerInjection();
    await WebSocketInjection.configureWebSocketLayerInjection();
    await ServiceInjection.configureServiceLayerInjection();
  }
}
