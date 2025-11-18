import 'dart:async';

import 'package:ignix/core/di/injection_locator.dart';
import 'package:ignix/core/extensions/dynamic_ext.dart';
import 'package:ignix/ui/common/bloc/network_latency/network_latency_bloc.dart';
import 'package:ignix/ui/common/bloc/network_latency/network_latency_event.dart';
import 'package:ignix/ui/settings_network_line/bloc/network_line_bloc.dart';
import 'package:ignix/ui/settings_network_line/bloc/network_line_event.dart';

class NetworkLatencyMonitorService {
  Timer? _periodicTimer;
  bool _isChecking = false;
  bool _isMonitoring = false;

  // 启动延迟时间（秒）
  static const int _startDelaySeconds = 10;
  // 检测间隔（分钟）
  static const int _checkIntervalMinutes = 1;
  // 延迟阈值（毫秒）
  static const int _latencyThresholdMs = 500;

  NetworkLatencyMonitorService();

  /// 开始监控网络延迟
  Future<void> startMonitoring() async {
    if (_isMonitoring) return;

    _isMonitoring = true;
    'NetworkLatencyMonitorService: 开始监控网络延迟'.log();

    // 先等待启动延迟，再执行第一次检测
    Timer(Duration(seconds: _startDelaySeconds), () async {
      if (!_isMonitoring) return; // 如果等待期间服务被停止，直接返回
      await _performLatencyCheck();

      // 再启动周期性定时器，每分钟检测一次
      _periodicTimer = Timer.periodic(
        const Duration(minutes: _checkIntervalMinutes),
        (timer) => _performLatencyCheck(),
      );
    });
  }

  /// 停止监控网络延迟
  void stopMonitoring() {
    if (!_isMonitoring) return;

    _isMonitoring = false;
    _periodicTimer?.cancel();
    _periodicTimer = null;

    'NetworkLatencyMonitorService: 停止监控网络延迟'.log();
  }

  /// 执行延迟检测
  Future<void> _performLatencyCheck() async {
    // 如果上次检测还在进行中，跳过本次检测
    if (_isChecking) {
      'NetworkLatencyMonitorService: 上次检测未完成，跳过本次检测'.log();
      return;
    }

    try {
      _isChecking = true;
      await _checkNetworkLatency();
    } catch (e) {
      'NetworkLatencyMonitorService: 检测过程中发生错误: $e'.log();
    } finally {
      _isChecking = false;
    }
  }

  /// 检测网络延迟
  Future<void> _checkNetworkLatency() async {
    try {
      final networkLineBloc = getIt<NetworkLineBloc>();
      final networkLatencyBloc = getIt<NetworkLatencyBloc>();
      final currentState = networkLineBloc.state;

      // 获取当前使用的网络线路
      final currentUrl = currentState.url;
      if (currentUrl.isEmpty) {
        'NetworkLatencyMonitorService: 当前网络线路为空，跳过检测'.log();
        return;
      }

      'NetworkLatencyMonitorService: 开始检测网络延迟，当前线路: $currentUrl'.log();
      networkLineBloc.add(const NetworkLineEvent.initial());

      // 使用 NetworkLineBloc 的方法检查延迟
      final currentLatency = networkLineBloc.getCurrentLatency();

      if (currentLatency == null) {
        'NetworkLatencyMonitorService: 无法获取当前线路延迟'.log();
        return;
      }

      'NetworkLatencyMonitorService: 当前线路延迟: ${currentLatency}ms'.log();

      // 使用 NetworkLineBloc 的 shouldShowLatencyWarning 方法
      final shouldShowWarning = networkLineBloc.shouldShowLatencyWarning(
        thresholdMs: _latencyThresholdMs,
      );

      if (shouldShowWarning) {
        'NetworkLatencyMonitorService: 发现更好的网络线路，触发延迟过高事件'.log();
        networkLatencyBloc.add(LatencyTooHigh(Duration(milliseconds: currentLatency)));
      } else if (currentLatency > _latencyThresholdMs) {
        'NetworkLatencyMonitorService: 当前线路延迟超过阈值，但未发现更好的网络线路，不显示弹窗'.log();
      } else {
        'NetworkLatencyMonitorService: 当前线路延迟正常 (${currentLatency}ms)'.log();
      }
    } catch (e) {
      e.log(message: "NetworkLatencyMonitorService: 检测网络延迟时发生错误");
    }
  }

  /// 获取监控状态
  bool get isMonitoring => _isMonitoring;

  /// 获取是否正在检测
  bool get isChecking => _isChecking;
}
