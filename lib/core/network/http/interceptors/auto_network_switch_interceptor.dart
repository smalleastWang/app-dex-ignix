import 'package:ignix/core/di/injection_locator.dart';
import 'package:ignix/core/extensions/dynamic_ext.dart';
import 'package:ignix/ui/settings_network_line/bloc/network_line_bloc.dart';
import 'package:ignix/ui/settings_network_line/bloc/network_line_event.dart';
import 'package:dio/dio.dart';

/// 自动网络切换拦截器
/// 当接口请求返回非200状态码时，自动切换到网络速度最快的线路
class AutoNetworkSwitchInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    _triggerAutoNetworkSwitch();
    handler.next(err);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    // 检查响应状态码，如果不是200系列，触发自动切换
    if (_shouldTriggerAutoSwitch(response.statusCode)) {
      _triggerAutoNetworkSwitch();
    }
    handler.next(response);
  }

  bool _shouldTriggerAutoSwitch(int? statusCode) {
    if (statusCode == null) return false;

    // 非2xx状态码都触发自动切换
    return statusCode < 200 || statusCode >= 300;
  }

  void _triggerAutoNetworkSwitch() {
    try {
      // 获取NetworkLineBloc实例并触发自动切换到最快线路
      final networkLineBloc = getIt<NetworkLineBloc>();
      networkLineBloc.add(const NetworkLineEvent.autoSwitchToFastest());
    } catch (e) {
      // 如果获取bloc失败，忽略错误，避免影响正常请求流程
      e.log(message: "Failed to trigger auto network switch");
    }
  }
}
