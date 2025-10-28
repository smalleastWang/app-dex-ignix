import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:webview_flutter/webview_flutter.dart';

part 'webview_state.freezed.dart';

@freezed
abstract class WebviewState with _$WebviewState {
  const factory WebviewState({
    @Default("") String title,
    WebViewController? controller,
  }) = _WebviewState;
}
