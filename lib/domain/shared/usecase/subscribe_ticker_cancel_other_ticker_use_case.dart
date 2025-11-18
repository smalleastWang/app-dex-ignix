import 'package:ignix/core/usecase/use_case.dart';
import 'package:ignix/domain/shared/entities/websocket_topics_constants.dart';
import 'package:ignix/domain/shared/repositories/websocket_repository.dart';

class SubscribeTickerCancelOtherTickerUseCase implements UseCase<Future<bool>, String> {
  final WebSocketRepository _repository;

  SubscribeTickerCancelOtherTickerUseCase(this._repository);

  @override
  Future<bool> call({required String params}) {
    final oldTickerTopics = _repository.getSubscribedTopics().where((item) => item.contains(TickerTopic.prefix));
    for (var oldTickerTopic in oldTickerTopics) {
      _repository.unsubscribe(oldTickerTopic);
    }

    return _repository.subscribe(WebSocketTopic.ticker(params).value);
  }
}
