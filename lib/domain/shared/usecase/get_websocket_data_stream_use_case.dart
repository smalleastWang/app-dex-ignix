import 'dart:async';

import 'package:ignix/core/usecase/use_case.dart';
import 'package:ignix/domain/shared/entities/websocket_message.dart';
import 'package:ignix/domain/shared/repositories/websocket_repository.dart';

class GetWebsocketDataStreamUseCase extends UseCase<Stream<WebSocketMessage>, void> {
  final WebSocketRepository _repository;

  GetWebsocketDataStreamUseCase(this._repository);

  @override
  FutureOr<Stream<WebSocketMessage>> call({required void params}) {
    return _repository.receiveSocketData();
  }
}
