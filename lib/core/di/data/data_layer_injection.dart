import 'package:ignix/core/di/data/local_module.dart';
import 'package:ignix/core/di/data/remote_module.dart';
import 'package:ignix/core/di/data/repository_module.dart';

class DataLayerInjection {
  static Future<void> configureDataLayerInjection() async {
    await LocalModule.configureLocalModuleInjection();
    await RemoteModule.configureRemoteModuleInjection();
    await RepositoryModule.configureRepositoryModuleInjection();
  }
}
