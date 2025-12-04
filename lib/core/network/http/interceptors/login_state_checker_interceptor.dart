import 'package:ignix/core/constants.dart';
import 'package:ignix/core/di/injection_locator.dart';
import 'package:ignix/core/network/socket/websocket_manager_v1.dart';
import 'package:ignix/domain/shared/usecase/refresh_websocket_user_token_use_case.dart';
import 'package:ignix/domain/user/usecase/is_login_use_case.dart';
import 'package:ignix/domain/user/usecase/logout_use_case.dart';
import 'package:ignix/ui/common/bloc/auth/auth_bloc.dart';
import 'package:ignix/ui/common/bloc/auth/auth_event.dart';
import 'package:ignix/ui/settings/bloc/account_bloc.dart';
import 'package:ignix/ui/settings/bloc/account_event.dart';
import 'package:dio/dio.dart';

class LoginStateCheckerInterceptor extends Interceptor {
  LoginStateCheckerInterceptor();

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) async {
    final isLogin = await getIt<IsLoginUseCase>().call(params: null);
    if (isLogin) {
      final data = response.data;
      if (data is Map && data["errno"] == ApiResponseErrorCode.invalidToken) {
        await getIt<LogoutUseCase>().call(params: null);
        await getIt<RefreshWebsocketUserTokenUseCase>().call(params: "");
        await getIt<WebsocketManagerV1>().refreshUserToken("");
        getIt<AuthBloc>().add(AuthEvent.tokenInvalid());
        getIt<AccountBloc>().add(AccountEvent.refreshAccountInfo());

        handler.reject(DioException(
          requestOptions: response.requestOptions,
          error: 'Token Invalid',
        ));
        return;
      }
    }

    super.onResponse(response, handler);
  }
}
