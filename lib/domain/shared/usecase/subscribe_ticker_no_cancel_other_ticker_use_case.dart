import 'package:ignix/core/usecase/use_case.dart';
import 'package:ignix/domain/shared/entities/websocket_topics_constants.dart';
import 'package:ignix/domain/shared/repositories/websocket_repository.dart';

class SubscribeTickerNoCancelOtherTickerUseCase implements UseCase<Future<bool>, String> {
  final WebSocketRepository _repository;

  SubscribeTickerNoCancelOtherTickerUseCase(this._repository);

  @override
  Future<bool> call({required String params}) {
    return _repository.subscribe(WebSocketTopic.ticker(params).value);
  }
}
