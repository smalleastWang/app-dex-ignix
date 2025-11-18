import 'package:ignix/core/wrapper/surf_talker_wrapper.dart';
import 'package:flutter/foundation.dart';
import 'package:talker/talker.dart';

class LoggerUtils {
  LoggerUtils._();

  static void log({LogLevel level = LogLevel.debug, dynamic message}) {
    if (!kDebugMode) return;
    SurfTalkerWrapper.talker.log("$message", logLevel: level);
  }

  static void logE({required dynamic message, required Object error, required StackTrace stackTrace}) {
    if (!kDebugMode) return;
    SurfTalkerWrapper.talker.log(
      "$message",
      exception: error,
      stackTrace: stackTrace,
      logLevel: LogLevel.error,
    );
  }
}
