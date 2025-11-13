import 'package:iginx/ui/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'base_redirect_handler.dart';

class MainAutoDiscoverRedirectHandler extends BaseRedirectHandler {
  @override
  Future<String?> handle(BuildContext context, GoRouterState state) async {
    return state.matchedLocation == AppRoutes.main ? AppRoutes.discover : null;
  }
}
