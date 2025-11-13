import 'package:iginx/core/di/injection_locator.dart';
import 'package:iginx/core/env.dart';
import 'package:iginx/core/network/network_constants.dart';
import 'package:iginx/domain/settings/usecase/get_network_line_use_case.dart';
import 'package:iginx/domain/settings/usecase/set_network_line_use_case.dart';
import 'package:iginx/domain/shared/usecase/connect_websocket_use_case.dart';
import 'package:iginx/domain/shared/usecase/disconnect_websocket_use_case.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;

import 'network_line_event.dart';
import 'network_line_state.dart';

class NetworkLineBloc extends Bloc<NetworkLineEvent, NetworkLineState> {
  final GetNetworkLineUseCase _getNetworkLineUseCase;
  final SetNetworkLineUseCase _setNetworkLineUseCase;

  NetworkLineBloc(
    this._getNetworkLineUseCase,
    this._setNetworkLineUseCase,
  ) : super(NetworkLineState(list: Env.listEndpoint, delayList: List.filled(Env.listEndpoint.length, ""))) {
    on<NetworkLineInitial>(_onNetworkLineInitial);
    on<PingNetworkLine>(_onNetworkLinePing);
    on<NetworkLine>(_onNetworkLine);
    on<AutoSwitchToFastest>(_onAutoSwitchToFastest);

    add(NetworkLineInitial());
  }

  Future<void> _onNetworkLineInitial(NetworkLineInitial event, Emitter<NetworkLineState> emit) async {
    final line = await _getNetworkLineUseCase.call(params: null);

    // 应用存储的网络线路到NetworkConstants，确保冷启动时使用正确的线路
    NetworkConstants.uploadBsaeUrl(baseUrl: line);

    emit(
      state.copyWith(url: line, index: state.list.indexOf(line) + 1),
    );

    final delayList = await Future.wait<String>(
      state.list.map((url) => _ping(url)),
    );
    add(NetworkLineEvent.pingNetworkLine(ping: delayList));
  }

  Future<void> _onNetworkLinePing(PingNetworkLine event, Emitter<NetworkLineState> emit) async {
    emit(state.copyWith(delayList: event.ping));
  }

  Future<void> _onNetworkLine(NetworkLine event, Emitter<NetworkLineState> emit) async {
    await _setNetworkLineUseCase.call(params: event.url);
    NetworkConstants.uploadBsaeUrl(baseUrl: event.url);
    emit(state.copyWith(url: event.url, index: state.list.indexOf(event.url) + 1));

    /// 重新链接socket
    await getIt<DisconnectWebSocketUseCase>().call(params: null);
    await getIt<ConnectWebSocketUseCase>().call(params: null);
  }

  Future<void> _onAutoSwitchToFastest(AutoSwitchToFastest event, Emitter<NetworkLineState> emit) async {
    // 如果延迟列表为空或者还没有测试完成，先进行ping测试
    if (state.delayList.isEmpty || state.delayList.any((delay) => delay.isEmpty)) {
      final delayList = await Future.wait<String>(
        state.list.map((url) => _ping(url)),
      );
      emit(state.copyWith(delayList: delayList));
    }

    // 找到延迟最小的线路
    final fastestUrl = _findFastestUrl();
    if (fastestUrl != null && fastestUrl != state.url) {
      // 切换到最快的线路
      await _setNetworkLineUseCase.call(params: fastestUrl);
      NetworkConstants.uploadBsaeUrl(baseUrl: fastestUrl);
      emit(state.copyWith(
        url: fastestUrl,
        index: state.list.indexOf(fastestUrl) + 1,
        isAutoSwitched: true,
      ));

      /// 重新链接socket
      await getIt<DisconnectWebSocketUseCase>().call(params: null);
      await getIt<ConnectWebSocketUseCase>().call(params: null);
    }
  }

  String? _findFastestUrl() {
    if (state.delayList.isEmpty || state.list.isEmpty) return null;

    int fastestIndex = -1;
    int minLatency = double.maxFinite.toInt();

    for (int i = 0; i < state.delayList.length; i++) {
      final delayStr = state.delayList[i];
      if (delayStr == "--ms") continue; // 跳过无法连接的线路

      // 解析延迟值
      final latencyMatch = RegExp(r'(\d+)ms').firstMatch(delayStr);
      if (latencyMatch != null) {
        final latency = int.tryParse(latencyMatch.group(1) ?? '');
        if (latency != null && latency < minLatency) {
          minLatency = latency;
          fastestIndex = i;
        }
      }
    }

    return fastestIndex >= 0 && fastestIndex < state.list.length ? state.list[fastestIndex] : null;
  }

  Future<String> _ping(String url) async {
    try {
      final stopwatch = Stopwatch()..start();
      await http.get(Uri.parse('https://$url/ping')).timeout(Duration(seconds: 5));
      stopwatch.stop();

      return "${stopwatch.elapsedMilliseconds}ms";
    } catch (e) {
      return "--ms";
    }
  }

  /// 获取当前线路的延迟（毫秒），如果无法获取则返回null
  int? getCurrentLatency() {
    if (state.url.isEmpty || state.list.isEmpty || state.delayList.isEmpty) {
      return null;
    }

    final currentIndex = state.list.indexOf(state.url);
    if (currentIndex == -1 || currentIndex >= state.delayList.length) {
      return null;
    }

    final delayStr = state.delayList[currentIndex];
    if (delayStr == "--ms" || delayStr.isEmpty) {
      return null;
    }

    // 解析延迟值
    final latencyMatch = RegExp(r'(\d+)ms').firstMatch(delayStr);
    return latencyMatch != null ? int.tryParse(latencyMatch.group(1) ?? '') : null;
  }

  /// 检查当前线路延迟是否超过指定阈值，并且是否有更好的线路可选
  bool shouldShowLatencyWarning({int thresholdMs = 500}) {
    final currentLatency = getCurrentLatency();
    if (currentLatency == null || currentLatency <= thresholdMs) {
      return false;
    }

    // 检查是否有更好的线路
    return _hasBetterOption(thresholdMs);
  }

  /// 检查是否有延迟小于等于阈值的其他线路
  bool _hasBetterOption(int thresholdMs) {
    if (state.delayList.isEmpty || state.list.isEmpty) return false;

    for (int i = 0; i < state.list.length; i++) {
      final url = state.list[i];
      if (url == state.url) continue; // 跳过当前线路

      if (i >= state.delayList.length) continue;

      final delayStr = state.delayList[i];
      if (delayStr == "--ms" || delayStr.isEmpty) continue; // 跳过无法连接的线路

      // 解析延迟值
      final latencyMatch = RegExp(r'(\d+)ms').firstMatch(delayStr);
      if (latencyMatch != null) {
        final latency = int.tryParse(latencyMatch.group(1) ?? '');
        if (latency != null && latency <= thresholdMs) {
          return true;
        }
      }
    }

    return false;
  }
}
