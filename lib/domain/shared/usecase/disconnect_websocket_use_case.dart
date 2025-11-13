import 'package:iginx/core/usecase/use_case.dart';
import 'package:iginx/domain/shared/repositories/websocket_repository.dart';

class DisconnectWebSocketUseCase implements UseCase<Future<void>, void> {
  final WebSocketRepository _repository;

  DisconnectWebSocketUseCase(this._repository);

  @override
  Future<void> call({required void params}) {
    return _repository.disconnect();
  }
}
