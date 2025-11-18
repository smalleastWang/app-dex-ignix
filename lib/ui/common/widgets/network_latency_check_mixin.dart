import 'package:ignix/core/di/injection_locator.dart';
import 'package:ignix/ui/common/bloc/network_latency/network_latency_bloc.dart';
import 'package:ignix/ui/common/bloc/network_latency/network_latency_event.dart';
import 'package:ignix/ui/settings_network_line/bloc/network_line_bloc.dart';
import 'package:ignix/ui/settings_network_line/bloc/network_line_event.dart';
import 'package:ignix/core/extensions/dynamic_ext.dart';

/// 网络延迟检查Mixin，提供便捷的延迟检查方法
mixin NetworkLatencyCheckMixin {
  /// 在执行操作时同时检查网络延迟（非阻塞）
  /// 立即执行操作，同时在后台检测延迟，如果延迟过高则自动显示弹窗
  ///
  /// [thresholdMs] 延迟阈值，默认500毫秒
  /// [forceCheck] 是否强制检查，如果为true则会重新ping所有线路
  void checkNetworkLatencyWithAction({
    int thresholdMs = 500,
    bool forceCheck = false,
  }) {
    "开始后台网络延迟检查".log();
    "延迟阈值: ${thresholdMs}ms, 强制检查: $forceCheck".log();

    // 在后台异步检查网络延迟，不阻塞用户操作
    _performBackgroundLatencyCheck(thresholdMs: thresholdMs, forceCheck: forceCheck);
  }

  /// 在执行重要操作前检查网络延迟（阻塞版本，保留向后兼容）
  /// 如果延迟过高且有更好的线路，则显示延迟警告弹窗
  ///
  /// [thresholdMs] 延迟阈值，默认500毫秒
  /// [forceCheck] 是否强制检查，如果为true则会重新ping所有线路
  /// 返回true表示可以继续执行操作，false表示应该等待用户处理网络问题
  Future<bool> checkNetworkLatencyBeforeAction({
    int thresholdMs = 500,
    bool forceCheck = false,
  }) async {
    "NetworkLatencyCheckMixin: 开始阻塞式网络延迟检查".log();
    "NetworkLatencyCheckMixin: 延迟阈值: ${thresholdMs}ms, 强制检查: $forceCheck".log();

    final networkLineBloc = getIt<NetworkLineBloc>();
    final networkLatencyBloc = getIt<NetworkLatencyBloc>();

    // 如果需要强制检查或延迟数据为空，重新检测
    if (forceCheck ||
        networkLineBloc.state.delayList.isEmpty ||
        networkLineBloc.state.delayList.any((delay) => delay.isEmpty)) {
      "NetworkLatencyCheckMixin: 需要重新检测网络延迟".log();
      "NetworkLatencyCheckMixin: 强制检查: $forceCheck, 延迟列表为空: ${networkLineBloc.state.delayList.isEmpty}".log();

      // 触发重新检测所有线路
      "NetworkLatencyCheckMixin: 触发网络线路重新检测".log();
      networkLineBloc.add(const NetworkLineEvent.initial());
    } else {
      "NetworkLatencyCheckMixin: 使用现有延迟数据".log();
    }

    // 检查是否需要显示延迟警告
    "NetworkLatencyCheckMixin: 检查是否需要显示延迟警告".log();
    final shouldShowWarning = networkLineBloc.shouldShowLatencyWarning(
      thresholdMs: thresholdMs,
    );
    "NetworkLatencyCheckMixin: 延迟警告状态: $shouldShowWarning".log();

    if (shouldShowWarning) {
      "NetworkLatencyCheckMixin: 延迟过高，获取当前延迟值".log();
      final currentLatency = networkLineBloc.getCurrentLatency();
      if (currentLatency != null) {
        "NetworkLatencyCheckMixin: 当前延迟: ${currentLatency}ms, 触发延迟过高弹窗".log();
        // 触发延迟过高事件，显示弹窗
        networkLatencyBloc.add(ManualTriggerLatencyTooHigh(latency: Duration(milliseconds: currentLatency)));
        "NetworkLatencyCheckMixin: 建议等待用户处理网络问题".log();
        return false; // 建议等待用户处理网络问题
      } else {
        "NetworkLatencyCheckMixin: 无法获取当前延迟值".log();
      }
    }

    "NetworkLatencyCheckMixin: 网络延迟正常，可以继续执行操作".log();
    return true; // 网络延迟正常，可以继续执行操作
  }

  /// 后台执行网络延迟检测的私有方法
  Future<void> _performBackgroundLatencyCheck({
    int thresholdMs = 500,
    bool forceCheck = false,
  }) async {
    try {
      "NetworkLatencyCheckMixin: 开始后台延迟检测".log();
      "NetworkLatencyCheckMixin: 延迟阈值: ${thresholdMs}ms, 强制检查: $forceCheck".log();

      final networkLineBloc = getIt<NetworkLineBloc>();
      final networkLatencyBloc = getIt<NetworkLatencyBloc>();

      // 首先检查现有数据
      bool needsCheck = forceCheck ||
          networkLineBloc.state.delayList.isEmpty ||
          networkLineBloc.state.delayList.any((delay) => delay.isEmpty);

      "NetworkLatencyCheckMixin: 检查是否需要重新检测: $needsCheck".log();
      if (needsCheck) {
        "NetworkLatencyCheckMixin: 触发网络线路重新检测".log();
        // 触发重新检测所有线路
        networkLineBloc.add(const NetworkLineEvent.initial());

        // 等待检测完成
        "NetworkLatencyCheckMixin: 等待网络检测完成，预计6秒".log();
        await Future.delayed(const Duration(seconds: 6));
        "NetworkLatencyCheckMixin: 网络检测完成".log();
      } else {
        "NetworkLatencyCheckMixin: 使用现有延迟数据".log();
      }

      // 检查是否需要显示延迟警告
      "NetworkLatencyCheckMixin: 检查是否需要显示延迟警告".log();
      final shouldShowWarning = networkLineBloc.shouldShowLatencyWarning(
        thresholdMs: thresholdMs,
      );
      "NetworkLatencyCheckMixin: 延迟警告状态: $shouldShowWarning".log();

      if (shouldShowWarning) {
        "NetworkLatencyCheckMixin: 延迟过高，获取当前延迟值".log();
        final currentLatency = networkLineBloc.getCurrentLatency();
        if (currentLatency != null) {
          "NetworkLatencyCheckMixin: 当前延迟: ${currentLatency}ms, 触发延迟过高弹窗".log();
          // 触发延迟过高事件，显示弹窗
          networkLatencyBloc.add(ManualTriggerLatencyTooHigh(latency: Duration(milliseconds: currentLatency)));
        } else {
          "NetworkLatencyCheckMixin: 无法获取当前延迟值".log();
        }
      } else {
        "NetworkLatencyCheckMixin: 网络延迟正常".log();
      }

      "NetworkLatencyCheckMixin: 后台延迟检测完成".log();
    } catch (e) {
      "NetworkLatencyCheckMixin: 后台延迟检测出错: $e".log();
      // 静默处理错误，不影响用户操作
      // 可以在这里记录日志
    }
  }

  /// 获取当前网络线路的延迟
  /// 返回延迟毫秒数，如果无法获取则返回null
  int? getCurrentNetworkLatency() {
    "NetworkLatencyCheckMixin: 获取当前网络延迟".log();
    final networkLineBloc = getIt<NetworkLineBloc>();
    final latency = networkLineBloc.getCurrentLatency();
    "NetworkLatencyCheckMixin: 当前网络延迟: ${latency ?? '无法获取'}ms".log();
    return latency;
  }

  /// 检查当前网络延迟是否超过阈值
  /// [thresholdMs] 延迟阈值，默认500毫秒
  bool isNetworkLatencyHigh({int thresholdMs = 500}) {
    "NetworkLatencyCheckMixin: 检查网络延迟是否超过阈值: ${thresholdMs}ms".log();
    final currentLatency = getCurrentNetworkLatency();
    final isHigh = currentLatency != null && currentLatency > thresholdMs;
    "NetworkLatencyCheckMixin: 延迟检查结果: $isHigh (当前: ${currentLatency ?? '未知'}ms, 阈值: ${thresholdMs}ms)".log();
    return isHigh;
  }
}
