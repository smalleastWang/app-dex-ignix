import 'package:freezed_annotation/freezed_annotation.dart';

part 'webview_event.freezed.dart';

@freezed
class WebviewEvent with _$WebviewEvent {
  const factory WebviewEvent.initialize({required Uri uri}) = Initialize;

  const factory WebviewEvent.loadUrl({required Uri uri}) = LoadUrl;

  const factory WebviewEvent.setTitle(String title) = SetTitle;
}
