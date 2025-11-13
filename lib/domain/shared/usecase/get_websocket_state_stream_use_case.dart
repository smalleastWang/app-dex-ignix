import 'dart:async';

import 'package:iginx/core/network/socket/websocket_manager.dart';
import 'package:iginx/core/usecase/use_case.dart';
import 'package:iginx/domain/shared/repositories/websocket_repository.dart';

class GetWebsocketStateStreamUseCase extends UseCase<Stream<WebSocketState>, void> {
  final WebSocketRepository _repository;

  GetWebsocketStateStreamUseCase(this._repository);

  @override
  FutureOr<Stream<WebSocketState>> call({required void params}) {
    return _repository.getSocketState();
  }
}
