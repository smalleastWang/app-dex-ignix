import 'package:freezed_annotation/freezed_annotation.dart';

part 'loading_state.freezed.dart';

@freezed
abstract class LoadingState with _$LoadingState {
  const factory LoadingState.initial() = Initial;

  const factory LoadingState.showedLoading({@Default('') String message}) = ShowedLoading;

  const factory LoadingState.dismissedLoading() = DismissedLoading;
}
