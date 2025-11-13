import 'package:iginx/core/usecase/use_case.dart';
import 'package:iginx/domain/shared/repositories/websocket_repository.dart';

class ConnectWebSocketUseCase implements UseCase<Future<void>, void> {
  final WebSocketRepository _repository;

  ConnectWebSocketUseCase(this._repository);

  @override
  Future<void> call({required void params}) {
    return _repository.connect();
  }
}
