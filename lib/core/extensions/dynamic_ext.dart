import 'package:iginx/core/utils/logger_utils.dart';
import 'package:talker/talker.dart';

extension DynamicExt on dynamic {
  void log({LogLevel level = LogLevel.debug, String? message}) {
    if (message?.contains("WebSocket") == true || (this is String && (this as String).contains("WebSocket"))) return;

    LoggerUtils.log(level: level, message: toString());
  }
}
