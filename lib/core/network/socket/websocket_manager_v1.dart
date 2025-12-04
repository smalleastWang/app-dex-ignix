import 'dart:async';
import 'dart:convert';
import 'dart:math';
import 'package:ignix/core/env.dart';
import 'package:ignix/core/network/socket/websocket_manager.dart';
import 'package:ignix/domain/shared/entities/subscribe_params.dart';
import 'package:ignix/domain/shared/usecase/network_latency_checker_use_case.dart';

import 'package:ignix/core/extensions/dynamic_ext.dart';
import 'package:ignix/core/network/network_constants.dart';
import 'package:ignix/core/utils/request_headers_utils.dart';
import 'package:ignix/domain/shared/entities/websocket_message.dart';
import 'package:web_socket_channel/io.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

class WebsocketManagerV1 {
  final String? userToken;
  String? _userToken;

  final NetworkLatencyCheckerUseCase networkLatencyCheckerUseCase;

  WebsocketManagerV1({
    this.userToken,
    required this.networkLatencyCheckerUseCase,
  }) : _userToken = userToken;



  // 重连相关状态
  Timer? _reconnectTimer;
  int _currentReconnectAttempts = 0;
  WebSocketState _state = WebSocketState.disconnected;
  final Set<SubscribeParams> _subscribedTopics = <SubscribeParams>{};
  final Random _random = Random();

  // 添加连接状态监听
  final StreamController<WebSocketState> _stateController = StreamController<WebSocketState>.broadcast();
  Stream<WebSocketState> getSocketState() => _stateController.stream;
  WebSocketState get currentState => _state;

  WebSocketChannel? _channel;

  final StreamController<WebSocketMessage> _dataStreamController = StreamController<WebSocketMessage>.broadcast();
  Stream<WebSocketMessage> receiveSocketData() => _dataStreamController.stream;

  List<SubscribeParams> getSubscribedTopics() => _subscribedTopics.toList();

  Future<void> connect() async {
    if (_state == WebSocketState.connecting || _state == WebSocketState.connected) return;

    _updateState(WebSocketState.connecting);
    _currentReconnectAttempts = 0;

    await _doConnect();
  }

  void _updateState(WebSocketState newState) {
    if (_state != newState) {
      _state = newState;
      _stateController.add(newState);
      "WebSocket state changed to: $newState".log();
    }
  }

  Future<void> _doConnect() async {
    try {
      // 检查网络连接
      if (!await _isNetworkAvailable()) {
        "WebSocket, Network not available, delaying reconnect".log();
        _scheduleReconnect(DisconnectReason.networkError);
        return;
      }
      Uri socketUrl = Uri.parse(NetworkConstants.wssBaseUrl).replace(
        path: "api/v1/ws",
        queryParameters: {
          "PLATFORM": await RequestHeadersUtils.getPlatform(),
          "Authorization": _userToken,
          "app_id": Env.appId
        },
      );
      "WebSocket, connect url = $socketUrl".log();

      _channel = IOWebSocketChannel.connect(socketUrl, headers: await RequestHeadersUtils.getRequestHeaders());
      
      "WebSocket, connect success".log();

      _updateState(WebSocketState.connected);
      _currentReconnectAttempts = 0; // 连接成功后重置计数器

      "WebSocket, Send all subscriptions topics, $_subscribedTopics".log();
      for (final topic in _subscribedTopics) {
        _doSubscription(topic);
      }

      _channel!.stream.listen(
        (dynamic data) {
          "WebSocket, Receive socket raw data: $data".log();

          if (data is! String) {
            "WebSocket, Receive socket raw data type no String".log();
            return;
          }

          try {
            final root = jsonDecode(data);
            Map<String, dynamic>? envelope;

            if (root is Map<String, dynamic>) {
              if (root.containsKey('action') && root.containsKey('data')) {
                envelope = {'action': root['action'], 'data': root['data']};
              } else if (root.containsKey('data') && root['data'] is Map<String, dynamic>) {
                final inner = root['data'] as Map<String, dynamic>;
                if (inner.containsKey('action')) {
                  envelope = {'action': inner['action'], 'data': inner['data']};
                }
              } else if (root.containsKey('group') && root.containsKey('data')) {
                envelope = {'action': root['group'], 'data': root['data']};
              }
            }

            if (envelope == null || !envelope.containsKey('action')) {
              "WebSocket, Receive data no has action field, skip. data = $root".log();
              return;
            }

            _dataStreamController.add(
              WebSocketMessage(
                topic: envelope['action'],
                data: jsonEncode(envelope['data']),
              ),
            );
          } catch (e) {
            e.log(message: "WebSocket, An error occurred in broadcast data.");
          }
        },
        onError: (error) {
          error.log(message: "WebSocket, listen.onError.");
          _handleDisconnection(DisconnectReason.networkError);
        },
        onDone: () {
          final closeCode = _channel?.closeCode;
          final closeReason = _channel?.closeReason;
          "WebSocket, connection closed, status code: $closeCode, reason: $closeReason".log();

          final reason = _classifyDisconnectReason(closeCode, closeReason);
          _handleDisconnection(reason);
        },
      );
    } catch (e) {
      e.log(message: "WebSocket, connect failure.");
      _handleDisconnection(DisconnectReason.networkError);
    }
  }

  DisconnectReason _classifyDisconnectReason(int? closeCode, String? closeReason) {
    if (closeCode == null) return DisconnectReason.unknown;

    switch (closeCode) {
      case 1000: // Normal closure
        return DisconnectReason.manual;
      case 1001: // Going away
      case 1006: // Abnormal closure
        return DisconnectReason.networkError;
      case 1011: // Server error
        return DisconnectReason.serverError;
      case 1008: // Policy violation (可能是认证错误)
        return DisconnectReason.authError;
      default:
        return DisconnectReason.unknown;
    }
  }

  void _handleDisconnection(DisconnectReason reason) {
    if (_state == WebSocketState.disconnecting || _state == WebSocketState.disconnected) {
      return; // 避免重复处理
    }

    _updateState(WebSocketState.disconnecting);

    // 对于认证错误，不应该自动重连
    if (reason == DisconnectReason.authError) {
      "WebSocket, Authentication error, manual intervention required".log();
      _updateState(WebSocketState.disconnected);
      return;
    }

    // 对于手动断开，不重连
    if (reason == DisconnectReason.manual) {
      _updateState(WebSocketState.disconnected);
      return;
    }

    _scheduleReconnect(reason);
  }

  void _scheduleReconnect(DisconnectReason reason) {
    if (_state == WebSocketState.reconnecting) return;

    if (!NetworkConstants.wssEnableUnlimitedReconnect &&
        _currentReconnectAttempts >= NetworkConstants.wssMaxReconnectAttempts) {
      'WebSocket, Maximum reconnection attempts reached $_currentReconnectAttempts/${NetworkConstants.wssMaxReconnectAttempts}'
          .log();
      _updateState(WebSocketState.disconnected);
      return;
    }

    _updateState(WebSocketState.reconnecting);

    // 实现指数退避策略
    final delay = _calculateReconnectDelay();

    "WebSocket, Scheduling reconnect in ${delay}ms, attempt: ${_currentReconnectAttempts + 1}${NetworkConstants.wssEnableUnlimitedReconnect ? " (Unlimited)" : "/${NetworkConstants.wssMaxReconnectAttempts}"}, reason: $reason"
        .log();

    _reconnectTimer?.cancel();
    _reconnectTimer = Timer(Duration(milliseconds: delay), () async {
      if (_state != WebSocketState.reconnecting) return;

      _currentReconnectAttempts++;

      // 先清理现有连接
      await _doDisconnect(false);

      if (NetworkConstants.wssEnableUnlimitedReconnect ||
          _currentReconnectAttempts <= NetworkConstants.wssMaxReconnectAttempts) {
        "WebSocket, Executing reconnect attempt $_currentReconnectAttempts".log();
        await _doConnect();
      } else {
        "WebSocket, Maximum reconnection attempts reached".log();
        _updateState(WebSocketState.disconnected);
      }
    });
  }

  int _calculateReconnectDelay() {
    const baseDelay = NetworkConstants.wssReconnectDelay;
    const maxDelay = 30000; // 最大30秒

    // 指数退避：基础延迟 * (2^重连次数) + 随机抖动
    final exponentialDelay = baseDelay * pow(2, _currentReconnectAttempts).toInt();
    final cappedDelay = min(exponentialDelay, maxDelay);

    // 添加随机抖动（±20%）避免雷群效应
    final jitter = (cappedDelay * 0.2 * (_random.nextDouble() - 0.5)).toInt();

    return cappedDelay + jitter;
  }

  Future<bool> _isNetworkAvailable() async {
    try {
      return (await networkLatencyCheckerUseCase.call(params: null)).isRight();
    } catch (e) {
      return false;
    }
  }

  Future<void> disconnect() async {
    _updateState(WebSocketState.disconnecting);
    await _doDisconnect(true);
    _updateState(WebSocketState.disconnected);
  }

  Future<void> _doDisconnect(bool isManual) async {
    "WebSocket, Disconnecting, isManual: $isManual".log();

    _reconnectTimer?.cancel();
    _reconnectTimer = null;

    await _channel?.sink.close();
    _channel = null;
  }

  Future<bool> subscribe(SubscribeParams topic) async {
    if (_subscribedTopics.contains(topic)) {
      return true;
    }

    _subscribedTopics.add(topic);

    if (_state == WebSocketState.connected) {
      _doSubscription(topic);
    } else if (_state == WebSocketState.disconnected) {
      // 如果断开连接，触发重连
      await connect();
    }
    // 如果正在重连，等待重连完成后会自动订阅所有topic

    return true;
  }

  void _doSubscription(SubscribeParams topic) {
    if (_channel == null || _state != WebSocketState.connected) return;

    final message = jsonEncode({
      'data': {
        'action': 'subscribe',
        'data': topic.toJson(),
      },
      "type": 2
    });

    try {
      "WebSocket, Subscribe success, message: $message".log();
      _channel!.sink.add(message);
    } catch (e) {
      e.log(message: "WebSocket, Subscribe failure, message: $message");
      _handleDisconnection(DisconnectReason.networkError);
    }
  }

  Future<bool> unsubscribe(SubscribeParams topic) async {
    if (!_subscribedTopics.contains(topic)) {
      return true;
    }

    _subscribedTopics.remove(topic);

    if (_state == WebSocketState.connected) {
      _doUnsubscription(topic);
    }

    return true;
  }

  void _doUnsubscription(SubscribeParams topic) {
    if (_channel == null || _state != WebSocketState.connected) return;

    final message = jsonEncode({
      'data':{
        'action': 'unsubscribe',
        'data': topic.toJson(),
      },
      "type": 2
    });

    try {
      "WebSocket, Unsubscribe success, message: $message".log();
      _channel!.sink.add(message);
    } catch (e) {
      e.log(message: "WebSocket, Unsubscribe failure, message: $message");
    }
  }

  Future<void> refreshUserToken(String userToken) async {
    await disconnect();
    _userToken = userToken;
    await connect();
  }

  // 清理资源
  void dispose() {
    _reconnectTimer?.cancel();
    _dataStreamController.close();
    _stateController.close();
    _channel?.sink.close();
  }
}
