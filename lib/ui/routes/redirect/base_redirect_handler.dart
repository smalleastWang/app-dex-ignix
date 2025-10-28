import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';

abstract class BaseRedirectHandler {
  Future<String?> handle(BuildContext context, GoRouterState state);
}
