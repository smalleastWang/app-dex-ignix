import 'package:freezed_annotation/freezed_annotation.dart';

part 'loading_event.freezed.dart';

@freezed
class LoadingEvent with _$LoadingEvent {
  const factory LoadingEvent.showLoading(String message) = ShowLoading;

  const factory LoadingEvent.dismissLoading() = DismissLoading;
}
