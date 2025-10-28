import 'package:flutter/material.dart';

class BuildContextService {
  BuildContextService._();

  static final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  static BuildContext? getGlobalBuildContext() => navigatorKey.currentContext;
}
