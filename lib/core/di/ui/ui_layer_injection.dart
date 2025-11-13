import 'package:iginx/core/di/ui/router_module.dart';

import 'bloc_module.dart';

class UiLayerInjection {
  static Future<void> configureUiLayerInjection() async {
    await BLoCModule.configureBLoCModuleInjection();
    await RouterModule.configureRouterModuleInjection();
  }
}
