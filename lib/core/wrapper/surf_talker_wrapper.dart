import 'package:talker_bloc_logger/talker_bloc_logger.dart';
import 'package:talker_dio_logger/talker_dio_logger.dart';
import 'package:talker_flutter/talker_flutter.dart';

class SurfTalkerWrapper {
  static final talker = TalkerFlutter.init(
    settings: TalkerSettings(
      maxHistoryItems: 50,
      // enabled  默认就是 true   直接true
      // enabled: Env.isSit || kDebugMode,
    ),
  );

  static final talkerDioLogger = TalkerDioLogger(
    talker: talker,
    settings: const TalkerDioLoggerSettings(
      printRequestHeaders: true,
      printRequestData: true,
      printResponseHeaders: true,
      printResponseData: true,
    ),
  );

  static final talkerBlocLogger = TalkerBlocObserver(
    talker: talker,
    settings: const TalkerBlocLoggerSettings(
      printCreations: true,
      printClosings: true,
      printStateFullData: true,
    ),
  );

  static final talkerGoRouterLogger = TalkerRouteObserver(talker);

  SurfTalkerWrapper._();
}
