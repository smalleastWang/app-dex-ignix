import 'package:Surf/core/di/injection_locator.dart';
import 'package:Surf/core/di/ui/build_context_service.dart';
import 'package:Surf/core/wrapper/surf_talker_wrapper.dart';
import 'package:Surf/ui/error/error_screen.dart';
import 'package:Surf/ui/routes/app_routes.dart';
import 'package:Surf/ui/routes/redirect/main_auto_discover_redirect_handler.dart';
import 'package:Surf/ui/routes/redirect/login_redirect_handler.dart';
import 'package:Surf/ui/routes/redirect/redirect_handler_manager.dart';
import 'package:flutter/foundation.dart';
import 'package:go_router/go_router.dart';

class RouterModule {
  static Future<void> configureRouterModuleInjection() async {
    getIt.registerSingleton(RedirectHandlerManager([
      LoginRedirectHandler(),
      MainAutoDiscoverRedirectHandler(),
    ]));

    getIt.registerSingleton<GoRouter>(
      GoRouter(
        navigatorKey: BuildContextService.navigatorKey,
        observers: [SurfTalkerWrapper.talkerGoRouterLogger],
        debugLogDiagnostics: kDebugMode,
        initialLocation: AppRoutes.main,
        routes: $appRoutes,
        errorBuilder: (context, state) => ErrorScreen(error: state.error.toString()),
        redirect: (context, state) async {
          final handlers = getIt<RedirectHandlerManager>().handlers;
          for (final handler in handlers) {
            final redirect = await handler.handle(context, state);
            if (redirect != null) {
              return redirect;
            }
          }
          return null;
        },
      ),
    );
  }
}
