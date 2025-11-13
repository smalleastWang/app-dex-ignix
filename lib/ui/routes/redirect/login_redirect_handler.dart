import 'package:iginx/core/di/injection_locator.dart';
import 'package:iginx/domain/user/usecase/is_login_use_case.dart';
import 'package:iginx/ui/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'base_redirect_handler.dart';

class LoginRedirectHandler extends BaseRedirectHandler {
  final IsLoginUseCase _isLoginUseCase;

  LoginRedirectHandler() : _isLoginUseCase = getIt<IsLoginUseCase>();

  @override
  Future<String?> handle(BuildContext context, GoRouterState state) async {
    bool isLogon = await _isLoginUseCase.call(params: null);
    if (!isLogon &&
        (state.matchedLocation == AppRoutes.profileDeposit ||
            state.matchedLocation == AppRoutes.profileSearch ||
            state.matchedLocation == AppRoutes.campaign)) {
      return AppRoutes.welcome;
    }
    return null;
  }
}
